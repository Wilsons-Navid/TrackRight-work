from fastapi import FastAPI, Body
from pydantic import BaseModel
from typing import Dict, List
from firebase_admin import credentials, initialize_app, messaging
import firebase_admin

# Init Firebase Admin (requires serviceAccountKey.json in same folder)
try:
    cred = credentials.Certificate("serviceAccountKey.json")
    initialize_app(cred)
except ValueError:
    # Already initialized or missing creds (skip in dev mode)
    pass

app = FastAPI(title="TrackRight API")

# In-memory storage for demo purposes
TRACKS: dict[str, list[dict]] = {}

class StatusUpdate(BaseModel):
    status: str
    note: str | None = None

class DelayReport(BaseModel):
    reason: str

@app.post("/deliveries/{delivery_id}/status")
def update_status(delivery_id: str, body: StatusUpdate):
    # Broadcast to topic for this delivery
    topic = f"delivery-{delivery_id}"
    try:
        messaging.send(messaging.Message(
            topic=topic,
            notification=messaging.Notification(
                title=f"Delivery {delivery_id} updated",
                body=f"Status: {body.status}" + (f" – {body.note}" if body.note else ""),
            ),
            data={"delivery_id": delivery_id, "status": body.status},
        ))
    except Exception as e:
        print("FCM error:", e)
    return {"ok": True}

@app.post("/deliveries/{delivery_id}/delay")
def report_delay(delivery_id: str, body: DelayReport):
    topic = f"delivery-{delivery_id}"
    try:
        messaging.send(messaging.Message(
            topic=topic,
            notification=messaging.Notification(
                title="Delay reported",
                body=body.reason,
            ),
            data={"delivery_id": delivery_id, "delay": "true"},
        ))
    except Exception as e:
        print("FCM error:", e)
    return {"ok": True}

@app.post("/deliveries/{delivery_id}/location")
def push_location(delivery_id: str, payload: Dict = Body(...)):
    # payload: {lat: float, lng: float, ts: str}
    TRACKS.setdefault(delivery_id, []).append(payload)
    return {"ok": True}

@app.get("/deliveries/{delivery_id}/track")
def get_track(delivery_id: str) -> List[Dict]:
    return TRACKS.get(delivery_id, [])
