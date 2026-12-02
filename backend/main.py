"""Talk2Me feedback backend: one stateless endpoint, POST /feedback (SAD 3.3).

Receives a transcript and a compact learner-profile summary, asks Claude for
grammar and vocabulary suggestions, and returns them. Nothing is stored or
logged (SRS 3.11). Run: uvicorn main:app --host 127.0.0.1 --port 8000
"""
import logging
from typing import Literal

import anthropic
from fastapi import FastAPI, HTTPException
from pydantic import BaseModel, Field, ValidationError

MODEL = "claude-sonnet-5-5"
log = logging.getLogger("uvicorn.error")  # prints in the uvicorn window


class FeedbackRequest(BaseModel):
    transcript: str = Field(min_length=1, max_length=5000)
    target_language: Literal["English", "German"]
    level: Literal["Beginner", "Intermediate", "Advanced"] | None = None  # None = "Not sure" (UC-O01 A2)
    profile_summary: str = Field(default="", max_length=2000)


class Suggestion(BaseModel):
    original: str
    suggested: str
    explanation: str
    pattern: str  # short label for the kind of mistake; the app counts these as learning patterns


class FeedbackResponse(BaseModel):
    grammar: list[Suggestion]
    vocabulary: list[Suggestion]


PROMPT = """You review a language learner's spoken journal entry. The text was transcribed by speech recognition.
Target language: {language}. Learner level: {level}.
Learner's recurring mistakes so far: {summary}

Give grammar and vocabulary suggestions for the transcript.
- Only flag real mistakes or clearly better word choices. If you are unsure, leave it out: a wrong correction is worse than none. Empty lists are fine.
- "original" is the exact wording from the transcript; "suggested" is the improved wording.
- "explanation" is one or two plain English sentences the learner can understand.
- "pattern" is a short reusable label for the kind of mistake (for example "dative after mit"). Reuse a label from the recurring mistakes when it fits.
- Ignore punctuation and capitalisation: they come from the speech recognizer, not the learner.

<transcript>
{transcript}
</transcript>"""

app = FastAPI(title="Talk2Me feedback")
client = anthropic.Anthropic(timeout=30.0)  # reads ANTHROPIC_API_KEY


# shortcut: no authentication, so bind to 127.0.0.1 only; add a shared secret before deploying
@app.post("/feedback", response_model=FeedbackResponse)
def feedback(req: FeedbackRequest) -> FeedbackResponse:
    prompt = PROMPT.format(
        language=req.target_language,
        level=req.level or "not specified",
        summary=req.profile_summary or "none yet",
        transcript=req.transcript,
    )
    try:
        response = client.messages.parse(
            model=MODEL,
            max_tokens=4000,
            messages=[{"role": "user", "content": prompt}],
            output_format=FeedbackResponse,
        )
    except anthropic.APIError as e:
        log.warning("Claude call failed: %s", e)  # the API's error text, never the transcript
        raise HTTPException(status_code=502, detail="Feedback service failed")
    except ValidationError:
        log.warning("Claude reply did not match the feedback schema")
        raise HTTPException(status_code=502, detail="Feedback service failed")
    if response.stop_reason != "end_turn" or response.parsed_output is None:
        log.warning("Unusable Claude reply: stop_reason=%s", response.stop_reason)
        raise HTTPException(status_code=502, detail="Unusable feedback response")
    return response.parsed_output
