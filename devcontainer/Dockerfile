FROM registry.fedoraproject.org/fedora:45

LABEL org.opencontainers.image.source=https://github.com/ai/env
LABEL org.opencontainers.image.description="Development environment for JS open source projects"
LABEL org.opencontainers.image.licenses=MIT

RUN dnf install -yq zsh micro git gh tig make gawk psmisc procps-ng curl \
  bind-utils iputils iproute libatomic nss dbus-libs atk at-spi2-atk cups-libs \
  libdrm libXcomposite libxkbcommon libXdamage libXrandr mesa-libgbm pango \
  alsa-lib jq which file lsof strace nmap-ncat libavif-tools ImageMagick \
  ffmpeg-free \
  && dnf clean all \
  && rm -rf /var/cache/dnf

ENV NODE_VERSION=26.14.0 \
  PNPM_VERSION=12.27.0 \
  NODE_24=24.22.3 \
  NODE_22=22.23.5 \
  DIFFT_VERSION=0.72.0 \
  BAT_VERSION=0.26.1 \
  RG_VERSION=15.2.0 \
  ATUIN_VERSION=18.24.6 \
  STARSHIP_VERSION=1.27.0 \
  PNPM_COMPLETION_VERSION=0.5.5 \
  SOCKET_FIREWALL_VERSION=1.16.0

ADD https://nodejs.org/dist/v${NODE_VERSION}/node-v${NODE_VERSION}-linux-x64.tar.gz /node.tar.xz
ADD https://nodejs.org/dist/v${NODE_24}/node-v${NODE_24}-linux-x64.tar.gz /node24.tar.xz
ADD https://nodejs.org/dist/v${NODE_22}/node-v${NODE_22}-linux-x64.tar.gz /node22.tar.xz
ADD https://github.com/pnpm/pnpm/releases/download/v$PNPM_VERSION/pnpm-linux-x64.tar.gz /pnpm.tar.gz
ADD https://github.com/eza-community/eza/releases/latest/download/eza_x86_64-unknown-linux-musl.tar.gz /eza.tar.gz
ADD https://github.com/Wilfred/difftastic/releases/download/$DIFFT_VERSION/difft-$DIFFT_VERSION-x86_64-unknown-linux-musl.tar.gz /difft.tar.gz
ADD https://github.com/sharkdp/bat/releases/download/v$BAT_VERSION/bat-v$BAT_VERSION-x86_64-unknown-linux-musl.tar.gz /bat.tar.gz
ADD https://github.com/BurntSushi/ripgrep/releases/download/$RG_VERSION/ripgrep-$RG_VERSION-x86_64-unknown-linux-musl.tar.gz /rg.tar.gz
ADD https://github.com/atuinsh/atuin/releases/download/v$ATUIN_VERSION/atuin-x86_64-unknown-linux-musl.tar.gz /atuin.tar.gz
ADD https://github.com/starship/starship/releases/download/v$STARSHIP_VERSION/starship-x86_64-unknown-linux-musl.tar.gz /starship.tar.gz
ADD https://github.com/g-plane/pnpm-shell-completion/releases/download/v$PNPM_COMPLETION_VERSION/pnpm-shell-completion_x86_64-unknown-linux-musl.tar.gz /pnpm-completion.tar.gz
ADD https://github.com/SocketDev/sfw-free/releases/download/v$SOCKET_FIREWALL_VERSION/sfw-free-linux-x86_64 /usr/local/bin/sfw
ADD https://github.com/anthropics/claude-code/releases/latest/download/claude-linux-x64.tar.gz /claude.tar.gz
ADD https://github.com/openai/codex/releases/latest/download/codex-x86_64-unknown-linux-musl.tar.gz /codex.tar.gz
ADD https://github.com/openai/codex/releases/latest/download/codex-code-mode-host-x86_64-unknown-linux-musl.tar.gz /codex-code-mode-host.tar.gz

RUN mkdir /usr/local/share/pnpm \
  && tar -xz -f /pnpm.tar.gz -C /usr/local/share/pnpm \
  && ln -s /usr/local/share/pnpm/pnpm /usr/local/bin/pnpm \
  && rm /pnpm.tar.gz \
  \
  && tar -xz -f /node.tar.xz -C /usr/local --remove-files --strip-components=1 \
  --exclude='*.md' --exclude='LICENSE' \
  --exclude='share' --exclude='bin/corepack' \
  && rm /node.tar.xz \
  \
  && tar -xzf /node24.tar.xz -O "node-v$NODE_24-linux-x64/bin/node" > /usr/local/bin/node24 \
  && tar -xzf /node22.tar.xz -O "node-v$NODE_22-linux-x64/bin/node" > /usr/local/bin/node22 \
  && chmod a+rx /usr/local/bin/node24 \
  && chmod a+rx /usr/local/bin/node22 \
  \
  && tar -xz -f /eza.tar.gz \
  && mv eza /usr/local/bin/eza \
  && chmod +x /usr/local/bin/eza \
  && rm /eza.tar.gz \
  \
  && tar -xz -f /difft.tar.gz \
  && mv difft /usr/local/bin/difft \
  && chmod +x /usr/local/bin/difft \
  && rm /difft.tar.gz \
  \
  && tar -xz -f /bat.tar.gz --strip-components=1 bat-v$BAT_VERSION-x86_64-unknown-linux-musl/bat \
  && mv bat /usr/local/bin/bat \
  && chmod +x /usr/local/bin/bat \
  && rm /bat.tar.gz \
  \
  && tar -xz -f /rg.tar.gz --strip-components=1 ripgrep-$RG_VERSION-x86_64-unknown-linux-musl/rg \
  && mv rg /usr/local/bin/rg \
  && chmod +x /usr/local/bin/rg \
  && rm /rg.tar.gz \
  \
  && tar -xz -f /atuin.tar.gz --strip-components=1 atuin-x86_64-unknown-linux-musl/atuin \
  && mv atuin /usr/local/bin/atuin \
  && chmod +x /usr/local/bin/atuin \
  && rm /atuin.tar.gz \
  \
  && tar -xz -f /starship.tar.gz \
  && mv starship /usr/local/bin/starship \
  && chmod +x /usr/local/bin/starship \
  && rm /starship.tar.gz \
  \
  && mkdir -p /usr/local/lib/zsh \
  && git clone -q https://github.com/zsh-users/zsh-syntax-highlighting /usr/local/lib/zsh/zsh-syntax-highlighting \
  && git clone https://github.com/zsh-users/zsh-autosuggestions /usr/local/lib/zsh/zsh-autosuggestions \
  && git clone https://github.com/jimhester/per-directory-history /usr/local/lib/zsh/per-directory-history \
  && mkdir -p /usr/local/lib/zsh/pnpm-shell-completion \
  && tar -xz -f /pnpm-completion.tar.gz -C /usr/local/lib/zsh/pnpm-shell-completion pnpm-shell-completion pnpm-shell-completion.plugin.zsh \
  && chmod a+x /usr/local/lib/zsh/pnpm-shell-completion/pnpm-shell-completion \
  && rm /pnpm-completion.tar.gz \
  \
  && chmod +x /usr/local/bin/sfw \
  \
  && tar -xzf /claude.tar.gz -C /usr/local/bin claude \
  && chmod +x /usr/local/bin/claude \
  && rm /claude.tar.gz \
  \
  && tar -xz -f /codex.tar.gz \
  && mv codex-x86_64-unknown-linux-musl /usr/local/bin/codex \
  && chmod +x /usr/local/bin/codex \
  && rm /codex.tar.gz \
  \
  && tar -xz -f /codex-code-mode-host.tar.gz \
  && mv codex-code-mode-host-x86_64-unknown-linux-musl /usr/local/bin/codex-code-mode-host \
  && chmod +x /usr/local/bin/codex-code-mode-host \
  && rm /codex-code-mode-host.tar.gz \
  \
  && useradd -s /bin/zsh developer

RUN mkdir -p /workspaces \
    && chown developer:developer /workspaces

RUN echo '{"arrowParens":"avoid","jsxSingleQuote":false,"quoteProps":"consistent","semi":false,"singleQuote":true,"sortImports":{"groups":["side_effect","side_effect_style","style",["builtin","external","unknown"],["internal","parent","sibling","index"]],"newlinesBetween":true,"order":"asc"},"trailingComma":"none","printWidth":80}' > /.oxfmtrc.json

USER developer

COPY --chown=developer:developer starship.toml /home/developer/.config/starship.toml
COPY --chown=developer:developer devcontainer/zshrc /home/developer/.zshrc

RUN micro -plugin install editorconfig \
  && mkdir -p ~/.local/share/pnpm/
