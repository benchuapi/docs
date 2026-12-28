"""BenchuAPI (本初 API) Anthropic Claude SDK quickstart.

Note: base_url must NOT end with /v1 — the SDK appends /v1/messages automatically.

Usage:
    pip install anthropic
    export BENCHU_API_KEY="sk-your-key"
    export BENCHU_MODEL="<model-from-https://benchuapi.com/pricing>"
    python examples/anthropic_quickstart.py
"""

import os
import anthropic

api_key = os.environ["BENCHU_API_KEY"]
model = os.environ["BENCHU_MODEL"]

client = anthropic.Anthropic(
    base_url="https://benchuapi.com",  # Do NOT append /v1
    api_key=api_key,
)

message = client.messages.create(
    model=model,
    max_tokens=256,
    messages=[{"role": "user", "content": "Say hello in one concise sentence."}],
)

for block in message.content:
    if getattr(block, "type", None) == "text":
        print(block.text)