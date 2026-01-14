export BREW="/opt/homebrew/bin"
export PATH="$BREW:$PATH"

# Add Homebrew completions to fpath (must be before compinit)
if type brew &>/dev/null; then
  fpath=("$(brew --prefix)/share/zsh/site-functions" $fpath)
fi