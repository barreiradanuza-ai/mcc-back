FROM python:3.11-slim

WORKDIR /app

# O driver Node do Playwright (>=1.66) precisa de libatomic.so.1, ausente no python:3.11-slim
RUN apt-get update && apt-get install -y --no-install-recommends libatomic1 \
    && rm -rf /var/lib/apt/lists/*

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

RUN playwright install --with-deps chromium

COPY . .

CMD uvicorn main:app --host 0.0.0.0 --port ${PORT:-8080}

