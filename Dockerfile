# syntax=docker/dockerfile:1.12
FROM python:3.12-slim

WORKDIR /app

# Install system deps
RUN apt-get update && apt-get install -y --no-install-recommends \
    ssh \
    curl \
    wget \
    && rm -rf /var/lib/apt/lists/*

# Install Python deps
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copy app files
COPY server.py .
COPY victim.py .
COPY backdoor_client.sh .
COPY .env.local .

# Create directories
RUN mkdir -p /root/.ssh && \
    chmod 700 /root/.ssh

# Expose dashboard port
EXPOSE 8000

# Run
CMD ["uvicorn", "server:app", "--host", "0.0.0.0", "--port", "8000"]
