from types import SimpleNamespace

import anthropic
import httpx2  # the Anthropic SDK's HTTP library
import pytest
from fastapi.testclient import TestClient

import main

api = TestClient(main.app)
BODY = {
    "transcript": "Ich bin gestern mit mein Freund in den Park gegangen.",
    "target_language": "German",
    "level": "Beginner",
    "profile_summary": "",
}


def fake_parse(monkeypatch, result=None, stop_reason="end_turn", error=None):
    calls = []

    def parse(**kwargs):
        calls.append(kwargs)
        if error:
            raise error
        return SimpleNamespace(parsed_output=result, stop_reason=stop_reason)

    monkeypatch.setattr(main.client.messages, "parse", parse)
    return calls


def test_returns_suggestions_and_empty_lists(monkeypatch):
    tip = main.Suggestion(original="mit mein Freund", suggested="mit meinem Freund",
                          explanation="'mit' takes the dative.", pattern="dative after mit")
    calls = fake_parse(monkeypatch, main.FeedbackResponse(grammar=[tip], vocabulary=[]))

    r = api.post("/feedback", json=BODY)

    assert r.status_code == 200
    assert r.json() == {"grammar": [tip.model_dump()], "vocabulary": []}  # F05: empty list is valid
    assert BODY["transcript"] in calls[0]["messages"][0]["content"]


@pytest.mark.parametrize("kwargs", [
    {"stop_reason": "refusal"},
    {"stop_reason": "max_tokens"},
    {"error": anthropic.APIConnectionError(request=httpx2.Request("POST", "https://api.anthropic.com"))},
])
def test_unusable_response_is_502(monkeypatch, kwargs):  # F04
    fake_parse(monkeypatch, main.FeedbackResponse(grammar=[], vocabulary=[]), **kwargs)
    assert api.post("/feedback", json=BODY).status_code == 502


@pytest.mark.parametrize("change", [{"transcript": ""}, {"target_language": "French"}, {"level": "Expert"}])
def test_rejects_invalid_requests_without_calling_claude(monkeypatch, change):
    calls = fake_parse(monkeypatch)
    assert api.post("/feedback", json=BODY | change).status_code == 422
    assert calls == []
