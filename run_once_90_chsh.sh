#!/bin/bash

FISH_PATH="/opt/homebrew/bin/fish"

# 1. Check if Fish is actually installed
if [ ! -x "$FISH_PATH" ]; then
  echo "Error: Fish shell not found at $FISH_PATH. Skipping shell change."
  exit 0
fi

# 2. Ensure fish is in allowed shells list (/etc/shells)
if ! grep -q "$FISH_PATH" /etc/shells; then
  echo "Adding Fish to /etc/shells..."
  echo "$FISH_PATH" | sudo tee -a /etc/shells
fi

# 3. Change shell only if it's not already set
if [ "$SHELL" != "$FISH_PATH" ]; then
  echo "Changing default shell to Fish..."
  chsh -s "$FISH_PATH"
fi