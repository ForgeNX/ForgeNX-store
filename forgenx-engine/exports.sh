# Umbrel OS reads this before it starts the Engine (and the coin apps, which
# depend on it); ForgeNX doesn't. It turns on the "umbrel" services in
# docker-compose.yml (the web container in front of the Engine's page, which
# adds the Engine's key) and points Umbrel's gateway at that container.
export COMPOSE_PROFILES=umbrel
export ENGINEPAGE=forgenx-engine-web

# This machine's address on the home network, which Umbrel doesn't give apps:
# the Engine shows it as the address to point miners at, and its miner scan
# starts on its network (the coin apps, which depend on the Engine, get it too).
# ForgeNX gives every app HOST_IP itself.
if [ -z "${HOST_IP:-}" ]; then
  HOST_IP="$(ip -4 route get 1.1.1.1 2>/dev/null | sed -n 's/.* src \([0-9.]*\).*/\1/p' | head -1)"
  export HOST_IP
fi
