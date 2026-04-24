FROM n8nio/n8n:latest

USER root

RUN apk add --no-cache \
    python3 \
    py3-pip \
    chromium \
    nss \
    freetype \
    harfbuzz \
    ca-certificates \
    ttf-freefont \
    bash

RUN python3 -m venv /opt/venv

RUN /opt/venv/bin/pip install --no-cache-dir playwright

RUN /opt/venv/bin/python -m playwright install chromium

RUN mkdir -p /home/node/scripts \
    && chown -R node:node /home/node/scripts

ENV PATH="/opt/venv/bin:$PATH"

USER node
