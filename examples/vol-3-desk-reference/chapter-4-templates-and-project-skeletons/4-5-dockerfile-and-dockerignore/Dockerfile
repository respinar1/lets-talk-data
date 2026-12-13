# [R] base image: pin the tag and avoid "latest"
FROM python:3.12-slim
# [O] show logs immediately instead of buffering them
ENV PYTHONUNBUFFERED=1
# [R] folder for all the following commands
WORKDIR /app
# [R] dependency list first, so this layer is cached
COPY requirements.txt .
# [R] install the packages
RUN pip install --no-cache-dir -r requirements.txt
# [R] code last, because it changes most often
COPY . .
# [O] create a normal user so the job does not run as root
RUN useradd --create-home appuser
USER appuser
# [R] exec form (a JSON array) so signals reach the program
CMD ["python", "-m", "pipeline.main"]
