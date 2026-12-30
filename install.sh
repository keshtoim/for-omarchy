#!/bin/bash
# Install the "local wallpapers in every Omarchy theme" rule.
set -euo pipefail

DIR=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)

install -Dm755 "$DIR/omarchy-local-wallpapers-sync" "$HOME/.local/bin/omarchy-local-wallpapers-sync"
install -Dm755 "$DIR/omarchy-local-wallpapers-watch" "$HOME/.local/bin/omarchy-local-wallpapers-watch"
install -Dm644 "$DIR/omarchy-local-wallpapers.service" "$HOME/.config/systemd/user/omarchy-local-wallpapers.service"
install -Dm755 "$DIR/20-link-local-wallpapers" "$HOME/.config/omarchy/hooks/theme-set.d/20-link-local-wallpapers"

systemctl --user daemon-reload
systemctl --user enable --now omarchy-local-wallpapers.service

echo "Готово: ~/Pictures/Wallpaper теперь виден в выборе обоев во всех темах."
