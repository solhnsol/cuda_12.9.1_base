FROM nvidia/cuda:12.9.1-cudnn-devel-ubuntu24.04

RUN apt-get update -y && \
    apt-get install -y --no-install-recommends \
    sudo \
    git \
    tmux \
    python3.12-dev \
    python3-pip && \
    rm -rf /var/lib/apt/lists/*

RUN printf "[global]\nbreak-system-packages = true\n" > /etc/pip.conf

WORKDIR /workspace

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt