FROM mcr.microsoft.com/devcontainers/java:1-21-bookworm

RUN apt-get update \
    && apt-get install --yes --no-install-recommends \
        libasound2 \
        libgl1 \
        libgtk-3-0 \
        libx11-xcb1 \
        libxi6 \
        libxrender1 \
        libxtst6 \
        maven \
        novnc \
        openbox \
        websockify \
        x11-utils \
        x11vnc \
        xvfb \
    && rm -rf /var/lib/apt/lists/*
