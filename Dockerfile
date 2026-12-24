# syntax=docker/dockerfile:1

FROM ghcr.io/actions/actions-runner:2.339.1

ARG GODOT_VERSION=4.8-stable
ARG GODOT_BINARY=Godot_v4.8-stable_linux.x86_64
ARG GODOT_SHA512=3b56f9fe8f0ea24c9af9ed820d6f7897664aef4aa0fba5fa8cfc2ed6022782bba1a7a1ca69b940e680b0e942b3e154c651db1609c9eb9c96f31f2fad8352193b
ARG VERSION=dev

USER root

RUN set -eux; \
    workdir="$(mktemp -d)"; \
    trap 'rm -rf "$workdir"' EXIT; \
    curl -fsSL --retry 3 --retry-all-errors \
      -o "$workdir/$GODOT_BINARY.zip" \
      "https://github.com/godotengine/godot-builds/releases/download/${GODOT_VERSION}/${GODOT_BINARY}.zip"; \
    echo "${GODOT_SHA512}  $workdir/$GODOT_BINARY.zip" | sha512sum -c -; \
    unzip -q "$workdir/$GODOT_BINARY.zip" -d "$workdir"; \
    install -m 0755 "$workdir/$GODOT_BINARY" /usr/local/bin/godot; \
    apt-get update; \
    apt-get install -y --no-install-recommends \
      libfontconfig1 \
      xvfb \
      xauth \
      mesa-vulkan-drivers \
      libvulkan1 \
      vulkan-tools \
      libxcursor1 \
      libxi6 \
      libxinerama1 \
      libxkbcommon0; \
    apt-get clean; \
    rm -rf /var/lib/apt/lists/*; \
    godot --version

LABEL org.opencontainers.image.source="https://github.com/Addono/actions-runner-wyrdbound" \
      org.opencontainers.image.title="actions-runner-wyrdbound" \
      org.opencontainers.image.description="GitHub Actions ARC runner image with Godot 4.8 and runtime packages" \
      org.opencontainers.image.version="${VERSION}"

USER runner
WORKDIR /home/runner
