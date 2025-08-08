from __future__ import annotations
from typing import Optional
import os, logging

logger = logging.getLogger(__name__)

# Try to init Firebase Admin if serviceAccountKey.json exists
_fcm_ready = False
try:
    from firebase_admin import credentials, initialize_app, messaging
    if os.path.isfile("serviceAccountKey.json"):
        cred = credentials.Certificate("serviceAccountKey.json")
        initialize_app(cred)
        _fcm_ready = True
        logger.info("Firebase Admin initialized: notifications enabled.")
    else:
        logger.warning("serviceAccountKey.json not found. Notifications disabled (no-op)." )
except Exception as e:
    logger.warning("Failed to init Firebase Admin: %s", e)
    messaging = None  # type: ignore

TOPIC_PREFIX = os.getenv("TOPIC_PREFIX", "delivery-")

def topic_for(delivery_id: str) -> str:
    return f"{TOPIC_PREFIX}{delivery_id}"

def push_notification(delivery_id: str, title: str, body: str, data: Optional[dict] = None) -> dict:
    if not _fcm_ready or messaging is None:
        logger.info("[NO-OP NOTIFY] %s | %s | %s | data=%s", delivery_id, title, body, data)
        return {"sent": 0, "noop": True}
    try:
        res = messaging.send(messaging.Message(
            topic=topic_for(delivery_id),
            notification=messaging.Notification(title=title, body=body),
            data={**(data or {}), "delivery_id": delivery_id},
        ))
        return {"sent": 1, "message_id": res}
    except Exception as e:
        logger.error("FCM send failed: %s", e)
        return {"sent": 0, "error": str(e)}
