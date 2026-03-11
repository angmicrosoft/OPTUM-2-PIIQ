
# Option 1 — Custom Multi-Agent Orchestration (Microsoft Agent Framework)

This file contains the Option 1 details extracted from <File>Approaches.docx</File>.

## Option 1 Details

**Overview:** This architecture uses a domain-specific multi-agent system built on the Microsoft Agent Framework (MAF) to coordinate tasks. It aligns with the BRD’s preference for a custom agent if needed. The system incorporates multiple specialized agents orchestrated by a central controller.

**LLM Orchestrator Agent:** Interprets questions, plans tool invocation, supports pre-defined and ad-hoc flows, handles multi-turn context, and enforces data access rules.

**Data Retrieval Agent:** Connects to Databricks, queries PIIQ star schema or denormalized views, uses the data dictionary for semantic accuracy, and filters data by manufacturer scope.

**Causal Analytics Agent:** Performs correlation-based influencing-factor analysis, supports trend change explanation, identifies under-indexing states/prescribers, analyzes competitor uptake, and produces structured insight objects.

**Narrative Generation Agent:** Converts analytics output into prescriber-ready and executive-ready summaries, ensures professional tone, includes disclaimers, and references relevant dimensions.

**Orchestration Flow:** MAF workflow connects agents in sequence or parallel. Extensible by adding new agents/tools without architecture changes.

**Azure Integration:** Integrates with Azure OpenAI, Azure Identity, and Azure container hosting.

**Pros & Cons:** Best BRD alignment, maximum extensibility, highest accuracy. Trade-off: more development effort.