from fastapi import FastAPI

from app.schemas.expense import ExpenseCreate, ExpenseResponse

app = FastAPI(title="BuildWise API", version="0.1.0")


@app.get("/health")
def health_check() -> dict[str, str]:
    return {"status": "ok"}


@app.post("/expenses", response_model=ExpenseResponse, status_code=200)
def create_expense(payload: ExpenseCreate) -> ExpenseResponse:
    """Day 1 milestone endpoint: accepts an expense payload and echoes success."""
    return ExpenseResponse(status="ok", expense=payload)
