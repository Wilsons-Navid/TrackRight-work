from fastapi import FastAPI, Body
from fastapi.middleware.cors import CORSMiddleware
from typing import List, Dict
from .schemas import StatusUpdate, DelayReport, GPSPoint, DeliveryCreate
from .storage import Store
from .notifications import push_notification, topic_for

app = FastAPI(title="TrackRight API", version="1.0.0")

# CORS: open for development
app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)

STORE = Store()

@app.get("/health")
def health():
    return {"ok": True, "topics_prefix": topic_for("")}

@app.post("/deliveries")
def create_delivery(body: DeliveryCreate):
    d = STORE.create_or_get_delivery(body.id, customer_phone=body.customer_phone, notes=body.notes)
    return d

@app.get("/deliveries/{delivery_id}")
def get_delivery(delivery_id: str):
    d = STORE.get_delivery(delivery_id)
    return d or {"error": "not_found"}

@app.post("/deliveries/{delivery_id}/status")
def update_status(delivery_id: str, body: StatusUpdate):
    d = STORE.set_status(delivery_id, body.status, body.note)
    title = f"Delivery {delivery_id} updated"
    msg = f"Status: {body.status}"
    if body.note:
        msg += f" – {body.note}"
    push_notification(delivery_id, title, msg, data={"status": body.status})
    return {"ok": True, "delivery": d}

@app.post("/deliveries/{delivery_id}/delay")
def report_delay(delivery_id: str, body: DelayReport):
    d = STORE.add_delay(delivery_id, body.reason)
    push_notification(delivery_id, "Delay reported", body.reason, data={"delay": "true"})
    return {"ok": True, "delivery": d}

@app.post("/deliveries/{delivery_id}/location")
def push_location(delivery_id: str, payload: GPSPoint):
    STORE.push_location(delivery_id, payload.model_dump())
    return {"ok": True}

@app.get("/deliveries/{delivery_id}/track")
def get_track(delivery_id: str) -> List[Dict]:
    return STORE.get_track(delivery_id)
