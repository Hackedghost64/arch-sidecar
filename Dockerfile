FROM python:3.11-slim

WORKDIR /app

# Install git for git-based change impact detection
RUN apt-get update && apt-get install -y --no-install-recommends git && rm -rf /var/lib/apt/lists/*

COPY . /app

RUN pip install --no-cache-dir .

ENTRYPOINT ["arch-sidecar", "serve"]
