"""Custom exceptions for the MAF agent pipeline."""


class MAFError(Exception):
    """Base exception for all MAF framework errors."""


class ReadOnlyViolationError(MAFError):
    """Raised when a write operation is attempted on a read-only connection."""


class AgentContractError(MAFError):
    """Raised when an agent violates its expected contract."""


class TokenBudgetExceededError(MAFError):
    """Raised when an agent run exceeds the session token budget."""


class OutOfScopeQueryError(MAFError):
    """Raised when a query targets data outside the permitted manufacturer scope."""
