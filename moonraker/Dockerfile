FROM docker.io/library/ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive
ARG REPO_HOST=github.com
ARG REPO_PATH=Arksine/moonraker.git

RUN apt-get update && apt-get install -y --no-install-recommends \
    git ca-certificates build-essential curl \
    python3 python3-venv python3-dev \
    libffi-dev libssl-dev libjpeg-dev zlib1g-dev \
    libsodium23 iproute2 systemd \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /opt
RUN git clone --depth 1 "https://${REPO_HOST}/${REPO_PATH}" /opt/moonraker

RUN python3 -m venv /opt/moonraker-env && \
    /opt/moonraker-env/bin/pip install --no-cache-dir --upgrade pip && \
    /opt/moonraker-env/bin/pip install --no-cache-dir -r /opt/moonraker/scripts/moonraker-requirements.txt

EXPOSE 7125

ENTRYPOINT ["/opt/moonraker-env/bin/python", "/opt/moonraker/moonraker/moonraker.py"]
CMD ["-d", "/opt/printer_data"]
