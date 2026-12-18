
# Stage 1: Builder
FROM python:3.12.12-slim AS builder

WORKDIR /build

RUN python -m venv /opt/venv

ENV PATH="/opt/venv/bin:$PATH"

COPY requirements.txt .

RUN pip install --no-cache-dir -r requirements.txt


# Stage 2: Runtime
FROM python:3.12.12-slim AS runtime
RUN apt-get update && \
    apt-get upgrade -y && \
    rm -rf /var/lib/apt/lists/*
WORKDIR /app

COPY --from=builder /opt/venv /opt/venv

ENV PATH="/opt/venv/bin:$PATH"

RUN useradd --create-home --uid 10001 appuser  
COPY --chown=appuser:appuser src/ ./src/
COPY --chown=appuser:appuser artifacts/model.joblib artifacts/metadata.json artifacts/champion.json ./models/
ARG GIT_SHA=local
RUN python -c "import json, pathlib; p = pathlib.Path('models/metadata.json'); m = json.loads(p.read_text()); m['model_version'] = '${GIT_SHA}'[:7]; p.write_text(json.dumps(m, indent=2))"
# إنشاء المستخدم الآمن


USER appuser

EXPOSE 8000

HEALTHCHECK --interval=30s \
  --timeout=5s \
  --start-period=15s \
  --retries=3 \
  CMD python -c "import urllib.request; urllib.request.urlopen('http://127.0.0.1:8000/health', timeout=3)" || exit 1

# استخدام المسار الكامل للـ uvicorn داخل البيئة الافتراضية للتأكد من عمله بدون أخطاء
CMD ["/opt/venv/bin/uvicorn", "src.app.main:app", "--host", "0.0.0.0", "--port", "8000"]
