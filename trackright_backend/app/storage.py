from __future__ import annotations
from typing import Dict, List, Any

class Store:
    def __init__(self) -> None:
        # deliveries: id -> dict
        self.deliveries: Dict[str, dict] = {}
        # tracks: id -> list[dict(lat,lng,ts)]
        self.tracks: Dict[str, list[dict]] = {}

    def create_or_get_delivery(self, delivery_id: str, **extra: Any) -> dict:
        d = self.deliveries.get(delivery_id)
        if not d:
            d = {"id": delivery_id, "status": "created", "note": None, "meta": extra}
            self.deliveries[delivery_id] = d
        return d

    def get_delivery(self, delivery_id: str) -> dict | None:
        return self.deliveries.get(delivery_id)

    def set_status(self, delivery_id: str, status: str, note: str | None = None) -> dict:
        d = self.create_or_get_delivery(delivery_id)
        d["status"] = status
        d["note"] = note
        return d

    def add_delay(self, delivery_id: str, reason: str) -> dict:
        d = self.create_or_get_delivery(delivery_id)
        d["status"] = "delayed"
        d["note"] = reason
        return d

    def push_location(self, delivery_id: str, point: dict) -> None:
        self.tracks.setdefault(delivery_id, []).append(point)

    def get_track(self, delivery_id: str) -> list[dict]:
        return self.tracks.get(delivery_id, [])
