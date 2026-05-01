if [[ "$(uname -s)" == "Darwin" ]]; then
  export BREW="/opt/homebrew/bin"
elif [[ -d "/home/linuxbrew/.linuxbrew/bin" ]]; then
  export BREW="/home/linuxbrew/.linuxbrew/bin"
fi

if [[ -n "$BREW" ]]; then
  export PATH="$BREW:$PATH"
fi

# Add Homebrew completions to fpath (must be before compinit)
if type brew &>/dev/null; then
  fpath=("$(brew --prefix)/share/zsh/site-functions" $fpath)
fi