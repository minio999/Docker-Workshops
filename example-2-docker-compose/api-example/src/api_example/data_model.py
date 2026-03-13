"""
Module with pydantic data models.
"""
from pydantic import BaseModel, NonNegativeInt


class ResponseBody(BaseModel):
    """Validation class for data returned by `multiply` request."""
    content: dict[str, NonNegativeInt]
