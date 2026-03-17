FROM python:3.11-slim

RUN pip install --no-cache-dir huggingface_hub[cli]

WORKDIR /data

COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

ENTRYPOINT ["/entrypoint.sh"]
