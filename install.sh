#!/bin/bash
set -e

if [[ -z "$1" ]]; then
  echo "Usage: $0 /path/to/disk_image.img"
  exit 1
fi

IMAGE="$1"

if [[ ! -f "$IMAGE" ]]; then
  echo "Error: Disk image not found!"
  exit 1
fi

echo "Copying MIDIPLAY.BIN into disk image..."
mcopy -i "$IMAGE" bin/MIDIPLAY.BIN ::/
echo
read -p "Also copy all music files from some_music/? (y/N): " answer

if [[ "$answer" =~ ^[Yy]$ ]]; then
  echo "Copying music files..."
  for file in some_music/*; do
    if [[ -f "$file" ]]; then
      filename=$(basename "$file")
      mcopy -i "$IMAGE" "$file" "::${filename}"
      echo "Copied: $filename"
    fi
  done
  echo "Music copy complete!"
else
  echo "Skipping music copy."
fi

echo "Done! Files successfully installed into disk image."
