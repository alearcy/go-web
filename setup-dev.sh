#!/bin/bash
# Setup script per installare le dipendenze di sviluppo

echo "Installing development tools..."

# Installa templ
echo "Installing templ..."
go install github.com/a-h/templ/cmd/templ@latest

# Installa air
echo "Installing air..."
go install github.com/air-verse/air@latest

echo "✅ Development tools installed successfully!"
echo ""
echo "Available commands:"
echo "  make dev      - Start development server with hot reload"
echo "  make build    - Build the application"
echo "  make generate - Generate templates"
