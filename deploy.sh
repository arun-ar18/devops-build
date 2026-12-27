#!/bin/bash

set -e

echo "Starting E-commerce application deployment..."

docker compose pull

docker compose up -d

echo "E-commerce application deployed successfully!"

docker compose ps