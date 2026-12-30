#!/bin/bash
# Install the rules from keshtoim/for-omarchy.
set -euo pipefail

DIR=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)

# Локальные обои во всех темах.
install -Dm755 "$DIR/omarchy-local-wallpapers-sync" "$HOME/.local/bin/omarchy-local-wallpapers-sync"
install -Dm755 "$DIR/omarchy-local-wallpapers-watch" "$HOME/.local/bin/omarchy-local-wallpapers-watch"
install -Dm644 "$DIR/omarchy-local-wallpapers.service" "$HOME/.config/systemd/user/omarchy-local-wallpapers.service"
install -Dm755 "$DIR/20-link-local-wallpapers" "$HOME/.config/omarchy/hooks/theme-set.d/20-link-local-wallpapers"

systemctl --user daemon-reload
systemctl --user enable --now omarchy-local-wallpapers.service
echo "Готово: ~/Pictures/Wallpaper теперь виден в выборе обоев во всех темах."

# Плавные анимации сворачивания/разворачивания окон.
install -Dm644 "$DIR/hypr-animations.lua" "$HOME/.config/hypr/animations.lua"
HYPRLAND_LUA="$HOME/.config/hypr/hyprland.lua"
touch "$HYPRLAND_LUA"
if ! grep -qF 'require("hypr.animations")' "$HYPRLAND_LUA"; then
  if grep -qF 'require("hypr.looknfeel")' "$HYPRLAND_LUA"; then
    sed -i '/require("hypr.looknfeel")/a require("hypr.animations")' "$HYPRLAND_LUA"
  else
    printf '\nrequire("hypr.animations")\n' >> "$HYPRLAND_LUA"
  fi
fi
# Тумблер «анимации выключены» в Omarchy загружается последним и перекрывает
# animations.enabled = true, поэтому включаем его явно.
omarchy toggle animations on
if [[ -n ${HYPRLAND_INSTANCE_SIGNATURE:-} ]] && command -v hyprctl >/dev/null; then
  hyprctl reload
fi
echo "Готово: плавные анимации окон подключены в ~/.config/hypr/hyprland.lua."
