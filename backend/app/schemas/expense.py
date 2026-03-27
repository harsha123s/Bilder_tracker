from datetime import date
from decimal import Decimal

from pydantic import BaseModel, Field


class ExpenseCreate(BaseModel):
    title: str = Field(min_length=2, max_length=120)
    amount: Decimal = Field(gt=0)
    category_id: str
    phase_id: str
    vendor: str | None = Field(default=None, max_length=120)
    expense_date: date
    notes: str | None = Field(default=None, max_length=1000)
    bill_url: str | None = None


class ExpenseResponse(BaseModel):
    status: str
    expense: ExpenseCreate
