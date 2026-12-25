FROM docker.io/library/ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive
ARG REPO_HOST=github.com
ARG REPO_PATH=Klipper3d/klipper.git

RUN apt-get update && apt-get install -y --no-install-recommends \
    git ca-certificates build-essential cmake \
    python3 python3-venv python3-dev \
    libffi-dev libssl-dev \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /opt
RUN git clone --depth 1 "https://${REPO_HOST}/${REPO_PATH}" /opt/klipper

RUN python3 -m venv /opt/klippy-env && \
    /opt/klippy-env/bin/pip install --no-cache-dir --upgrade pip && \
    /opt/klippy-env/bin/pip install --no-cache-dir -r /opt/klipper/scripts/klippy-requirements.txt

RUN cd /opt/klipper && /opt/klippy-env/bin/python -c "import klippy.chelper; klippy.chelper.get_ffi()"

ENTRYPOINT ["/opt/klippy-env/bin/python", "/opt/klipper/klippy/klippy.py"]
CMD ["/opt/printer_data/config/printer.cfg", "-l", "/opt/printer_data/logs/klippy.log", "-a", "/opt/printer_data/comms/klippy.sock"]
