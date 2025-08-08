from pydantic import BaseModel, Field
from typing import Optional, List

class StatusUpdate(BaseModel):
    status: str = Field(..., examples=["created","assigned","in_transit","delivered","delayed","canceled"]) 
    note: Optional[str] = None

class DelayReport(BaseModel):
    reason: str

class GPSPoint(BaseModel):
    lat: float
    lng: float
    ts: str

class DeliveryCreate(BaseModel):
    id: str
    customer_phone: Optional[str] = None
    notes: Optional[str] = None
