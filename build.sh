#!/bin/bash

set -e

echo "Starting E-commerce Docker image build..."

docker build -t arunar86/ecommerce-dev:latest .

echo "Docker image built successfully!"