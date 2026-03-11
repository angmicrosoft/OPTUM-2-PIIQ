"""Integration test — run a single question through the full orchestrator pipeline.

Usage::

    uv run python -m tests.integration_test

Streams workflow events in real-time so you can see exactly which agents
are invoked, when they complete, and what errors occur.
"""

from __future__ import annotations

import asyncio
import logging
import sys
import time

from dotenv import load_dotenv

load_dotenv()

logging.basicConfig(
    level=logging.INFO,
    format="%(asctime)s | %(levelname)-7s | %(name)s | %(message)s",
    datefmt="%H:%M:%S",
    stream=sys.stdout,
)
logger = logging.getLogger("integration_test")

QUESTION = "What action should I take to increase market share?"


async def run_integration_test() -> None:
    """Run the orchestrator with streaming events and log every step."""
    from maf.agents.orchestrator import create_client, create_orchestrator

    logger.info("=" * 60)
    logger.info("INTEGRATION TEST START")
    logger.info("Question: %s", QUESTION)
    logger.info("=" * 60)

    # --- Build ---
    t0 = time.perf_counter()
    logger.info("[1/3] Creating client...")
    client = create_client()
    logger.info("[2/3] Building orchestrator workflow...")
    workflow = create_orchestrator(client=client)
    build_time = time.perf_counter() - t0
    logger.info("[3/3] Workflow built in %.2fs", build_time)

    # --- Run with streaming ---
    logger.info("-" * 60)
    logger.info("Running workflow (streaming mode)...")
    t1 = time.perf_counter()

    stream = workflow.run(QUESTION, stream=True, include_status_events=True)

    final_result = None
    event_count = 0

    async for event in stream:
        event_count += 1
        elapsed = time.perf_counter() - t1
        etype = getattr(event, "type", "unknown")
        executor = getattr(event, "executor_id", None) or ""

        if etype == "started":
            logger.info("[%.1fs] EVENT #%d  WORKFLOW STARTED", elapsed, event_count)
        elif etype == "executor_invoked":
            logger.info("[%.1fs] EVENT #%d  INVOKED  agent=%s", elapsed, event_count, executor)
        elif etype == "executor_completed":
            logger.info("[%.1fs] EVENT #%d  COMPLETED  agent=%s", elapsed, event_count, executor)
        elif etype == "executor_failed":
            details = getattr(event, "details", None)
            logger.error(
                "[%.1fs] EVENT #%d  FAILED  agent=%s  details=%s",
                elapsed, event_count, executor, details,
            )
        elif etype == "output":
            data = getattr(event, "data", None)
            preview = str(data)[:300] if data else ""
            logger.info(
                "[%.1fs] EVENT #%d  OUTPUT  agent=%s  preview=%.300s",
                elapsed, event_count, executor, preview,
            )
        elif etype == "superstep_started":
            iteration = getattr(event, "iteration", "?")
            logger.info("[%.1fs] EVENT #%d  SUPERSTEP START  iter=%s", elapsed, event_count, iteration)
        elif etype == "superstep_completed":
            iteration = getattr(event, "iteration", "?")
            logger.info("[%.1fs] EVENT #%d  SUPERSTEP END  iter=%s", elapsed, event_count, iteration)
        elif etype == "status":
            state = getattr(event, "state", None)
            logger.info("[%.1fs] EVENT #%d  STATUS  state=%s", elapsed, event_count, state)
        elif etype == "error":
            data = getattr(event, "data", None)
            logger.error("[%.1fs] EVENT #%d  ERROR  %s", elapsed, event_count, data)
        elif etype == "warning":
            data = getattr(event, "data", None)
            logger.warning("[%.1fs] EVENT #%d  WARNING  %s", elapsed, event_count, data)
        elif etype in ("magentic_orchestrator", "group_chat", "handoff_sent"):
            data = getattr(event, "data", None)
            preview = str(data)[:200] if data else ""
            logger.info(
                "[%.1fs] EVENT #%d  %s  %.200s",
                elapsed, event_count, etype.upper(), preview,
            )
        else:
            logger.info("[%.1fs] EVENT #%d  type=%s  executor=%s", elapsed, event_count, etype, executor)

    # --- Final result ---
    final_result = await stream.get_final_response()
    total_time = time.perf_counter() - t1

    logger.info("-" * 60)
    logger.info("WORKFLOW COMPLETE  events=%d  time=%.2fs", event_count, total_time)

    if final_result is not None:
        outputs = final_result.get_outputs()
        logger.info("Outputs count: %d", len(outputs))
        for i, output in enumerate(outputs):
            logger.info("--- Output %d ---", i)
            logger.info("%s", str(output)[:1000])

        timeline = final_result.status_timeline
        if timeline:
            logger.info("Status timeline: %s", timeline)
    else:
        logger.warning("No final result returned")

    logger.info("=" * 60)
    logger.info("INTEGRATION TEST END")
    logger.info("=" * 60)


if __name__ == "__main__":
    asyncio.run(run_integration_test())
