FROM python:3.11-slim

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    PIP_NO_CACHE_DIR=1

WORKDIR /app

RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential gcc curl \
 && rm -rf /var/lib/apt/lists/*

COPY requirements.txt .
RUN pip install --upgrade pip && pip install -r requirements.txt

# project
COPY notebooks ./notebooks
RUN mkdir -p /app/outputs

# default entrypoint runs notebook headlessly via papermill
ENTRYPOINT ["papermill", "notebooks/solution_dwh_coding_challenge.ipynb", "outputs/run_executed.ipynb"]
# optional params can be appended by the script (e.g., -p input_path /mnt/input -p output_dir /app/outputs)
