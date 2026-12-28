"""BenchuAPI (本初 API) OpenAI-compatible SDK quickstart.

Usage:
    pip install openai
    export BENCHU_API_KEY="sk-your-key"
    export BENCHU_MODEL="<model-from-https://benchuapi.com/pricing>"
    python examples/openai_quickstart.py
"""

import os
from openai import OpenAI

api_key = os.environ["BENCHU_API_KEY"]
model = os.environ["BENCHU_MODEL"]

client = OpenAI(
    base_url="https://benchuapi.com/v1",
    api_key=api_key,
)

# 1. Non-streaming example
resp = client.chat.completions.create(
    model=model,
    messages=[{"role": "user", "content": "Say hello in one concise sentence."}],
)
print("Non-stream:", resp.choices[0].message.content)

# 2. Streaming example
print("Stream: ", end="", flush=True)
stream = client.chat.completions.create(
    model=model,
    messages=[{"role": "user", "content": "List three benefits of clear API docs."}],
    stream=True,
)
for chunk in stream:
    delta = chunk.choices[0].delta.content if chunk.choices else None
    if delta:
        print(delta, end="", flush=True)
print()