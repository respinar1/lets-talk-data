# Dockerfile
FROM python:3.12 AS build
WORKDIR /w
COPY requirements.txt .
RUN pip install --no-cache-dir --prefix=/install -r requirements.txt
FROM python:3.12-slim
RUN useradd -m app
WORKDIR /app
COPY --from=build /install /usr/local
COPY --chown=app:app . .
USER app
CMD ["python", "app.py"]
