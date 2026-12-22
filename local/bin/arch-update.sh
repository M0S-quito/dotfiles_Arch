#!/usr/bin/env bash

set -euo pipefail

SNAPSHOT_DIR="/.snapshots"
TIMESTAMP="$(date +%Y%m%d_%H%M%S)"

# Create snapshot directory
sudo mkdir -p "$SNAPSHOT_DIR"

# Create read-only root snapshot
sudo btrfs subvolume snapshot -r / \
  "$SNAPSHOT_DIR/root_pre_update_$TIMESTAMP"

# Update system and AUR packages
yay -Syu

echo "[DONE] System update completed."
