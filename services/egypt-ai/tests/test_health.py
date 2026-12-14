from fastapi.testclient import TestClient
from main import app

client = TestClient(app)

def test_health():
    response = client.get('/health')
    assert response.status_code == 200
    assert response.json()['status'] == 'ok'

def test_command_requires_text():
    response = client.post('/v1/commands', json={'project_id': 'p1', 'text': '  '})
    assert response.status_code == 400
