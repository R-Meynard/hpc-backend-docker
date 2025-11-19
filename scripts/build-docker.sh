#!/bin/bash
set -e

echo "🐳 Building Docker Image"
echo "════════════════════════════════════════════════════"

# Build arguments
INCLUDE_DEEPLEARNING="${1:-false}"
GO_VERSION="1.24.0"

docker build \
    --progress=plain \
    --build-arg INCLUDE_DEEPLEARNING="$INCLUDE_DEEPLEARNING" \
    --build-arg GO_VERSION="$GO_VERSION" \
    -t hpc-backend:latest \
    -f cpp-dev-tools/Dockerfile \
    ./cpp-dev-tools

echo ""
echo "✅ Docker image built successfully!"
echo ""
echo "Usage:"
echo "  docker-compose up -d"
