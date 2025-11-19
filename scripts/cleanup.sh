#!/bin/bash

echo "🧹 Cleaning up..."

# Stop containers
docker-compose -f docker-compose-mservice-test4.yml down

# Remove build artifacts
rm -rf build/
rm -rf workspace/build/

# Clean Go cache
go clean -cache 2>/dev/null || true

# Clean pip cache
pip3 cache purge 2>/dev/null || true

echo "✅ Cleanup complete!"
