FROM ghcr.io/drmicalet/arch-base-privileged:latest

LABEL maintainer="drmicalet"
LABEL description="Ollama with Vulkan support for AMD GPUs"
LABEL version="v1-vulkan"

RUN pacman -Syu --noconfirm && \
    pacman -S --noconfirm --needed \
    curl wget git \
    vulkan-radeon vulkan-icd-loader vulkan-tools \
    && pacman -Sc --noconfirm

RUN curl -fsSL https://ollama.com/install.sh | sh

RUN mkdir -p /data/ollama

ENV OLLAMA_HOST=0.0.0.0:11434
ENV OLLAMA_MODELS=/data/ollama
ENV OLLAMA_VULKAN=1

EXPOSE 11434

COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

VOLUME ["/data"]
ENTRYPOINT ["/entrypoint.sh"]
