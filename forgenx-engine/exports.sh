# Umbrel OS reads this before it starts the Engine (and the coin apps, which
# depend on it); ForgeNX doesn't. It turns on the "umbrel" services in
# docker-compose.yml (the web container in front of the Engine's page, which
# adds the Engine's key) and points Umbrel's gateway at that container.
export COMPOSE_PROFILES=umbrel
export ENGINEPAGE=forgenx-engine-web
