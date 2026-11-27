FROM python:3.11-slim

WORKDIR /app

ENV PATH="/app:/app/.venv/bin:$PATH"

RUN apt-get update && apt-get install -y --no-install-recommends git ca-certificates && rm -rf /var/lib/apt/lists/*

COPY . /app

RUN pip install --no-cache-dir .

ENTRYPOINT ["arch-sidecar", "serve"]
