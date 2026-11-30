FROM python:3.11-alpine AS builder

WORKDIR /app

COPY requirements.txt .
ENV VIRTUAL_ENV=/opt/venv
RUN python -m venv $VIRTUAL_ENV
ENV PATH="$VIRTUAL_ENV/bin:$PATH"
RUN pip install --no-cache-dir -r requirements.txt

COPY src/ ./src/

FROM python:3.11-alpine

WORKDIR /app

ENV VIRTUAL_ENV=/opt/venv
ENV PATH="$VIRTUAL_ENV/bin:$PATH"
RUN addgroup -S appgroup && adduser -S appuser -G appgroup


COPY --from=builder --chown=appuser:appgroup /app/src /app/src
COPY --from=builder --chown=appuser:appgroup /opt/venv /opt/venv

EXPOSE 8080
USER appuser
CMD ["uvicorn", "src.main:app", "--host", "0.0.0.0", "--port", "8080"]

