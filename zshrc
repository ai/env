# History
HISTSIZE=10000
SAVEHIST=10000
HISTFILE=~/.local/share/history/histfile
setopt appendhistory
setopt inc_append_history
setopt hist_ignore_all_dups

# Colors
autoload -U colors && colors

# Key bindings
bindkey -e
bindkey ';5D' backward-word # Ctrl+Left
bindkey ';5C' forward-word  # Ctrl+Right
stty intr '^X'              # Replace Ctrl+C to Ctrl+X
stty susp undef             # Disable Ctrl + Z

# Force keeping home folder clean
export XDG_CACHE_HOME="$HOME/.cache"
export XDG_CONFIG_HOME="$HOME/.config"
export XDG_DATA_HOME="$HOME/.local/share"
export GNUPGHOME="$XDG_DATA_HOME/gnupg"
export NODE_COMPILE_CACHE="$XDG_CACHE_HOME/node"
export NPM_CONFIG_USERCONFIG="$XDG_CONFIG_HOME/npmrc"
export RIPGREP_CONFIG_PATH="$XDG_CONFIG_HOME/ripgreprc"

if [ -d "$XDG_DATA_HOME/claude" ]; then
  export CLAUDE_CONFIG_DIR="$XDG_DATA_HOME/claude"
fi
if [ -d "$XDG_DATA_HOME/codex" ]; then
  export CODEX_HOME="$XDG_DATA_HOME/codex"
fi

# Completion
zstyle :compinstall filename "$HOME/.zshrc"
autoload -Uz compinit
compinit -i -d "$XDG_CACHE_HOME/zcompcache"

# Zsh plugins
export HISTORY_BASE="$XDG_CACHE_HOME/zsh_directory_history"
for plugin in \
  zsh-syntax-highlighting/zsh-syntax-highlighting.zsh \
  zsh-autosuggestions/zsh-autosuggestions.zsh \
  per-directory-history/per-directory-history.zsh \
  pnpm-shell-completion/pnpm-shell-completion.plugin.zsh
do
  for dir in ~/.local/lib/zsh /usr/local/lib/zsh; do
    if [[ -f $dir/$plugin ]]; then
      source $dir/$plugin
      break
    fi
  done
done

# Local binaries
export PATH="$HOME/.local/bin:$PATH"

# Prompt
if command -v starship > /dev/null 2>&1; then
  eval "$(starship init zsh)"
elif [ -f ~/.local/bin/starship ]; then
  eval "$(~/.local/bin/starship init zsh)"
fi

# History
if [ -f ~/.local/bin/atuin ]; then
  eval "$(~/.local/bin/atuin init zsh --disable-up-arrow)"
fi

# Rip Grep

# Console editor
export EDITOR=micro

# Fix Bat in light console
export BAT_THEME=ansi

# Release function
release() {
  local VERSION=$(grep -oP '(?<="version": ")[^"]*' package.json)

  if [ -z "$VERSION" ]; then
    echo "Version not found in package.json"
    return 1
  fi

  git add . &&
    git commit -m "Release $VERSION version" &&
    git tag -s "$VERSION" -m "$VERSION" &&
    git push
}

# Aliases
alias g='git'
alias ..='cd ..'
alias l='ls --all'
alias ll='ls --long --all --git'

if command -v bat > /dev/null 2>&1; then
  alias cat='bat'
fi
if command -v eza > /dev/null 2>&1; then
  alias ls='eza'
fi

alias t='dev node --run test'
alias pn='dev pnpm'
alias pnx='dev sfw pnpm dlx'
alias pui='pnpm update --interactive --latest -r --include-github-actions'
alias pu='pnpm update -r'
alias pui1='pnpm update --interactive --latest'
alias pu1='pnpm update'

if [ -n "$container" ]; then
  if [ -d "$HOME/.local/share/pnpm" ]; then
    export PNPM_HOME="$HOME/.local/share/pnpm"
    export PATH="$PNPM_HOME/bin/:$PATH"
  fi
  alias dev='command'
  pnpm() {
    sfw pnpm "$@"
  }

  if [ -z "$SSH_AUTH_SOCK" ] && [ -S "/run/user/1000/gcr/ssh" ]; then
    export SSH_AUTH_SOCK="/run/user/1000/gcr/ssh"
  fi

  install_claude() {
    curl -fL \
      -o ./claude-linux-x64.tar.gz \
      https://github.com/anthropics/claude-code/releases/latest/download/claude-linux-x64.tar.gz

    mkdir -p ~/.local/bin
    tar -xzf ./claude-linux-x64.tar.gz -C ~/.local/bin claude
    chmod +x ~/.local/bin/claude
    rm -f ./claude-linux-x64.tar.gz
  }

  install_codex() {
    for binary in codex codex-code-mode-host; do
      curl -fL \
        -o ./$binary-x86_64-unknown-linux-musl.tar.gz \
        https://github.com/openai/codex/releases/latest/download/$binary-x86_64-unknown-linux-musl.tar.gz

      tar -xzf ./$binary-x86_64-unknown-linux-musl.tar.gz
      mv ./$binary-x86_64-unknown-linux-musl ~/.local/bin/$binary
      chmod +x ~/.local/bin/$binary
      rm -f ./$binary-x86_64-unknown-linux-musl.tar.gz
    done
  }
else
  export PATH="/home/ai/.local/lib/node/node_modules/.bin/:$PATH"

  alias dev='/home/ai/Projects/env/bin/dev'
  alias devup='dev --up'
  alias devdown='dev --down'
  pnpm() {
    /home/ai/Projects/env/bin/dev sfw pnpm "$@"
  }
  alias node='dev node'
  alias multiocular='dev --port pnpm multiocular'

  # Load YubiKey PIV key to ssh-agent
  piv() {
    ssh-add -e /usr/lib64/libykcs11.so.2 > /dev/null 2>&1
    ssh-add -s /usr/lib64/libykcs11.so.2
  }

  export OLLAMA_HOST=127.0.0.1:11435
  export PATH="$HOME/.local/lib/ollama/bin/:$PATH"

  # Run git hooks inside Dev Container
  export GIT_CONFIG_PARAMETERS="'core.hooksPath=/home/ai/Projects/env/hooks-trap'"

  # Fast way to Dev projects
  if [ -d ~/Projects ]; then
    cdpath=(. ~/Projects)
  fi

  # Zed
  alias e='~/Projects/env/bin/zed-isolate .'
fi
