#!/bin/sh
# Entrypoint for `coder dotfiles` and other automated bootstrap tools.
# Delegates to scripts/setup in non-interactive mode.
exec "$(dirname "$0")/scripts/setup" --non-interactive
