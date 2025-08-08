# TrackRight FastAPI Backend

Simple, no-auth backend for TrackRight with:
- Delivery status updates
- Delay reports
- **FCM push notifications to topics** (`delivery-<id>`) — optional
- Free GPS tracking endpoints (driver posts GPS; map polls polyline)

## Quick Start

### 0) Python env
```bash
python -m venv .venv
source .venv/bin/activate      # Windows: .venv\Scripts\activate
pip install -r requirements.txt
```

### 1) (Optional) Enable FCM notifications
- Place your Firebase Admin **serviceAccountKey.json** in the project root (same folder as this README).
- If the file is missing, the API still runs but **notifications are no-ops** (logged only).

### 2) Run
```bash
uvicorn app.main:app --reload --port 8000
```

### 3) Try it
- Create a delivery (optional) and then update status, report delay, and push locations:
```bash
# Status update (sends push to topic: delivery-1234)
curl -X POST http://localhost:8000/deliveries/1234/status -H "Content-Type: application/json" -d "{"status":"in_transit"}"

# Report delay (sends push)
curl -X POST http://localhost:8000/deliveries/1234/delay -H "Content-Type: application/json" -d "{"reason":"Flat tire"}"

# Push GPS point
curl -X POST http://localhost:8000/deliveries/1234/location -H "Content-Type: application/json" -d "{"lat":4.05,"lng":9.7,"ts":"2025-08-08T12:00:00Z"}"

# Get track
curl http://localhost:8000/deliveries/1234/track
```

### 4) Flutter setup
- Set `ApiClient.baseUrl` in your Flutter app to this server URL.
  - Android emulator → `http://10.0.2.2:8000`
  - iOS simulator / desktop → `http://localhost:8000`
  - Physical device → use your machine's LAN IP, e.g., `http://192.168.1.23:8000` (and ensure firewall allows it).

---

## Notes
- Storage is in-memory for demo purposes (resets on restart). Swap `app.storage` with a DB later.
- Notifications use Firebase Admin. Without `serviceAccountKey.json`, they are safely skipped.
