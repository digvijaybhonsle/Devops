FROM python:3.11-slim

WORKDIR /app

COPY app ./app

CMD ["python", "-c", "from app.main import get_status; print(get_status())"]
