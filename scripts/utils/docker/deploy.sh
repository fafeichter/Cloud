#!/bin/bash

# ==========================
# Deploys Docker containers.
# ==========================

deploy_docker_app() {
  # Go to the directory of the repository containing all compose files
  cd $DOCKER_COMPOSE_DEPLOYMENTS_DIRECTORY

  # Update the repository containing all compose files
  execute git pull

  # Go to the subdirectory of the repository where the compose file of the according application is located
  cd .$1

  # Load the secrets rendered by Vault in addition to the .env file
  if [ -f "../vault/rendered/docker$1.env" ]
  then
    export COMPOSE_ENV_FILES=".env,../vault/rendered/docker$1.env"
  fi

  # Deploy the app with compose
  execute docker compose build --no-cache
  execute docker compose up --pull=always --wait --wait-timeout=600 -d

  # Clean up unused / untagged images on local host and in the Docker registry
  execute docker system prune -a -f
  execute docker exec docker-registry registry garbage-collect --delete-untagged /etc/distribution/config.yml
}

run_docker_app() {
  # Go to the directory of the repository containing all compose files
  cd $DOCKER_COMPOSE_DEPLOYMENTS_DIRECTORY

  # Update the repository containing all compose files
  execute git pull

  # Go to the subdirectory of the repository where the compose file of the according service is located
  cd .$1

  # Run the one-time command on a service with compose and remove the container when it exits
  execute docker compose build --no-cache
  execute docker compose run --pull=always --rm $2

  # Clean up unused / untagged images on local host and in the Docker registry
  execute docker system prune -a -f
  execute docker exec docker-registry registry garbage-collect --delete-untagged /etc/distribution/config.yml
}