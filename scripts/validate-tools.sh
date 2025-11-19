#!/bin/bash

echo "🔍 Validating Development Tools"
echo "════════════════════════════════"

tools=(
    "gcc:GCC 13"
    "g++:G++ 13"
    "clang:Clang 17"
    "go:Go"
    "python3:Python 3.11"
    "rustc:Rust"
    "cmake:CMake"
    "make:Make"
    "ninja:Ninja"
    "git:Git"
    "docker:Docker"
)

for tool in "${tools[@]}"; do
    cmd="${tool%:*}"
    name="${tool#*:}"
    if command -v "$cmd" &> /dev/null; then
        version=$($cmd --version 2>&1 | head -1)
        echo "✅ $name: $version"
    else
        echo "❌ $name: NOT FOUND"
    fi
done

echo ""
echo "🐹 Go Tools"
which golangci-lint > /dev/null && echo "✅ golangci-lint" || echo "❌ golangci-lint"
which gopls > /dev/null && echo "✅ gopls" || echo "❌ gopls"

echo ""
echo "🐍 Python Packages"
python3 -m pip list | grep -E "numpy|scipy|torch|tensorflow|fastapi" || echo "❌ Some packages missing"

echo ""
echo "✨ Validation complete!"
