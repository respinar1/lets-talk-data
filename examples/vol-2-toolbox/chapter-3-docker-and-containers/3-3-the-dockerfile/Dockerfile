# Dockerfile
# base image, pinned tag
FROM python:3.12-slim
# all later paths are relative to /app
WORKDIR /app
# dependency list first: this layer caches
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
# code last: it changes most often
COPY . .
# exec form, runs when the container starts
CMD ["python", "app.py"]
