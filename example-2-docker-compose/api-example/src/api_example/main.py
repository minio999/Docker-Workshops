"""
Backend API entrypoint
"""
from fastapi import FastAPI

from api_example.data_model import ResponseBody


app = FastAPI()


@app.post("/multiply")
async def get_target(
    x: int,
    y: int,
) -> ResponseBody:
    """Returns a dictionary with passed integers and their product."""
    data = {
        'content': {
            'integer-1': x,
            'integer-2': y,
            'product': x * y
        }
    }
    return ResponseBody(**data)
