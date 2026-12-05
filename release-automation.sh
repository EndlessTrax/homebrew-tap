#!/bin/bash

# Release automation script for kura Homebrew tap
# This is a template showing what the automation would do

set -e

echo "Starting release automation for kura..."

# Get current version from tag
VERSION=$(git describe --tags --abbrev=0)
echo "Current version: $VERSION"

# Build for both architectures
echo "Building for darwin/arm64..."
GOOS=darwin GOARCH=arm64 CGO_ENABLED=0 go build -o kura-darwin-arm64

echo "Building for darwin/amd64..."
GOOS=darwin GOARCH=amd64 CGO_ENABLED=0 go build -o kura-darwin-amd64

# Create release packages
echo "Creating release packages..."
tar -czf "kura_${VERSION}_darwin_arm64.tar.gz" kura-darwin-arm64 LICENSE README.md
tar -czf "kura_${VERSION}_darwin_amd64.tar.gz" kura-darwin-amd64 LICENSE README.md

# Generate checksums
echo "Generating checksums..."
shasum -a 256 "kura_${VERSION}_darwin_arm64.tar.gz" "kura_${VERSION}_darwin_amd64.tar.gz" > checksums.txt

echo "Release automation complete!"
echo "Files created:"
ls -la "kura_${VERSION}"*
echo "Checksums:"
cat checksums.txt