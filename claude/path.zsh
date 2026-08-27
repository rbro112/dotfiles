if [[ -n "${OPENROUTER_API_KEY:-}" ]]; then
  export ANTHROPIC_BASE_URL="${ANTHROPIC_BASE_URL:-https://openrouter.ai/api}"
  export ANTHROPIC_AUTH_TOKEN="$OPENROUTER_API_KEY"
  export ANTHROPIC_API_KEY=""
fi

export CLAUDE_HOME="$HOME/.local/bin"
export PATH="$CLAUDE_HOME:$PATH"
