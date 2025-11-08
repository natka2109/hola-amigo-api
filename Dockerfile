FROM python:3.12-slim

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    PIP_NO_CACHE_DIR=1

WORKDIR /app

# install deps
COPY requirements.txt .
RUN pip install --upgrade pip && pip install -r requirements.txt

# copy app code
COPY . .

EXPOSE 49490
CMD ["python", "-m", "uvicorn", "main:app", "--host", "0.0.0.0", "--port", "49490"]