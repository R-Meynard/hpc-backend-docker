#!/bin/bash
set -e

echo "🚀 Setting up HPC + Backend Development Environment"
echo "════════════════════════════════════════════════════"

# Create necessary directories
mkdir -p workspace/{golang,cpp-samples,python-scripts,cuda-samples,mpi-examples,build}
mkdir -p kubernetes
mkdir -p scripts

echo "✅ Workspace structure created"

# Make scripts executable
chmod +x scripts/*.sh
echo "✅ Scripts made executable"

# Initialize Git if needed
if [ ! -d .git ]; then
    git init
    echo "✅ Git repository initialized"
fi

# Create .gitignore
cat > .gitignore << 'EOF'
# Build artifacts
build/
dist/
*.o
*.a
*.so
*.dylib
*.dll

# IDE
.vscode/
.idea/
*.swp
*.swo
*~

# Python
__pycache__/
*.py[cod]
*.egg-info/
.env
venv/

# Go
vendor/
go.sum

# Rust
target/
Cargo.lock

# Environment
.env
.env.local
EOF
echo "✅ .gitignore created"

# Create .dockerignore
cat > .dockerignore << 'EOF'
.git
.gitignore
.vscode
.idea
*.md
node_modules
__pycache__
*.pyc
build/
dist/
.env
.env.local
EOF
echo "✅ .dockerignore created"

echo ""
echo "════════════════════════════════════════════════════"
echo "✨ Setup complete! Next steps:"
echo ""
echo "1. Start containers:"
echo "   docker-compose -f docker-compose-mservice-test4.yml up -d"
echo ""
echo "2. Open DevContainer in VS Code:"
echo "   - Open command palette (Ctrl+Shift+P)"
echo "   - Type: 'Remote-Containers: Reopen in Container'"
echo ""
echo "3. Validate tools:"
echo "   bash scripts/validate-tools.sh"
echo ""
