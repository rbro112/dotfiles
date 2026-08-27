# NVM initialization
if [ -s "$NVM_DIR/nvm.sh" ]; then
  \. "$NVM_DIR/nvm.sh"
  [ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"
elif command -v brew &> /dev/null; then
  NVM_HOMEBREW_PREFIX="$(brew --prefix nvm 2>/dev/null)"
  if [ -s "$NVM_HOMEBREW_PREFIX/nvm.sh" ]; then
    \. "$NVM_HOMEBREW_PREFIX/nvm.sh"
    [ -s "$NVM_HOMEBREW_PREFIX/etc/bash_completion.d/nvm" ] && \. "$NVM_HOMEBREW_PREFIX/etc/bash_completion.d/nvm"
  fi
  unset NVM_HOMEBREW_PREFIX
fi
