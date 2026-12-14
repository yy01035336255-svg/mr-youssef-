from fastapi import FastAPI, HTTPException
from pydantic import BaseModel, HttpUrl
from typing import List, Dict, Optional
import uuid
import httpx

app = FastAPI(title="Egypt AI", version="0.2.0")

class CommandRequest(BaseModel):
    project_id: str
    text: str
    attachments: List[str] = []

class CommandResponse(BaseModel):
    command_id: str
    status: str
    message: str

class TestRequest(BaseModel):
    url: HttpUrl
    method: str = "GET"
    headers: Dict[str, str] = {}

class TestResponse(BaseModel):
    ok: bool
    status_code: Optional[int] = None
    latency_ms: Optional[int] = None
    error: Optional[str] = None

@app.get("/health")
def health():
    return {"status": "ok", "service": "egypt-ai", "configured": False}

@app.post("/v1/commands", response_model=CommandResponse)
def create_command(payload: CommandRequest):
    if not payload.text.strip():
        raise HTTPException(status_code=400, detail="Command text is required")
    return CommandResponse(
        command_id=str(uuid.uuid4()),
        status="accepted",
        message="Command received. Orchestration is not configured yet."
    )

@app.post("/v1/tools/test", response_model=TestResponse)
async def test_tool(payload: TestRequest):
    import time
    start = time.perf_counter()
    try:
        async with httpx.AsyncClient(timeout=10.0, follow_redirects=True) as client:
            response = await client.request(payload.method, str(payload.url), headers=payload.headers)
        latency = int((time.perf_counter() - start) * 1000)
        return TestResponse(ok=200 <= response.status_code < 400, status_code=response.status_code, latency_ms=latency)
    except Exception as exc:
        return TestResponse(ok=False, error=str(exc))
