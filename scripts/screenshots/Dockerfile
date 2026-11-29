# The VHS image plus every terminal app Gilt themes, so screenshots do not depend on the host.
FROM ghcr.io/charmbracelet/vhs:v0.12.1

# Pi needs Node 22, Debian ships 20.
COPY --from=node:22.21.1-trixie-slim /usr/local /usr/local

RUN apt-get update \
 && apt-get install -y --no-install-recommends neovim xz-utils bat starship curl ca-certificates webp git \
 && ln -s /usr/bin/batcat /usr/local/bin/bat \
 && rm -rf /var/lib/apt/lists/*

RUN npm install -g @anthropic-ai/claude-code@2.1.319 @earendil-works/pi-coding-agent@1.5.0

# Debian's hx ships without tree-sitter grammars, the release tarball has them.
RUN curl -fsSL --retry 10 --retry-delay 5 --retry-all-errors https://github.com/helix-editor/helix/releases/download/25.07.1/helix-25.07.1-x86_64-linux.tar.xz \
    | tar -xJ -C /opt \
 && ln -s /opt/helix-25.07.1-x86_64-linux/hx /usr/local/bin/hx

RUN curl -fsSL --retry 10 --retry-delay 5 --retry-all-errors https://github.com/Gaurav-Gosain/tuios/releases/download/v0.12.1/tuios_0.12.1_Linux_x86_64.tar.gz \
    | tar -xz -C /usr/local/bin tuios

# Pi downloads fd and ripgrep at startup unless they are already installed.
RUN apt-get update \
 && apt-get install -y --no-install-recommends fd-find ripgrep \
 && ln -s /usr/bin/fdfind /usr/local/bin/fd \
 && rm -rf /var/lib/apt/lists/*
