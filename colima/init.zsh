# Colima Docker socket setup for Supabase compatibility
# Auto-starts colima and creates symlink to standard /var/run/docker.sock

# Auto-start colima if not running
if command -v colima &> /dev/null && ! colima status &> /dev/null; then
  colima start --quiet &> /dev/null &
fi

COLIMA_SOCK="$HOME/.colima/default/docker.sock"

if [ -S "$COLIMA_SOCK" ]; then
  export DOCKER_HOST="unix:///var/run/docker.sock"

  # Always ensure symlink points to current colima socket
  if [ "$(readlink /var/run/docker.sock 2>/dev/null)" != "$COLIMA_SOCK" ]; then
    sudo ln -sf "$COLIMA_SOCK" /var/run/docker.sock
  fi
fi
