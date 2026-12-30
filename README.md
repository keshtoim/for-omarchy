# for-omarchy

Небольшие правила и кастомизации для [Omarchy](https://omarchy.org).

## Локальные обои во всех темах

Делает все изображения и видео из `~/Pictures/Wallpaper` (включая уже существующие и будущие вложенные папки) доступными для смены обоев в **любой** теме Omarchy — стоковой или пользовательской.

### Что делает

- `omarchy-local-wallpapers-sync` — рекурсивно собирает медиафайлы из `~/Pictures/Wallpaper` и раскладывает их жёсткими ссылками (или симлинками, если жёсткая ссылка невозможна) в `~/.config/omarchy/backgrounds/<тема>/` для каждой темы. Жёсткие ссылки не занимают лишнего места и сохраняют работу `omarchy theme bg next`; реальные файлы пользователя в папках тем не перезаписываются, удалённые из коллекции файлы вычищаются.
- `omarchy-local-wallpapers-watch` — следит через `inotifywait` за `~/Pictures/Wallpaper`, `~/.config/omarchy/themes` и `/usr/share/omarchy/themes`: новые файлы, подпапки и темы подхватываются автоматически.
- `omarchy-local-wallpapers.service` — systemd-сервис пользователя, запускающий watcher при входе и после перезагрузки.
- `20-link-local-wallpapers` — хук `theme-set`, который дополнительно синхронизирует ссылки при смене темы.

### Установка

Нужны `inotify-tools` (`inotifywait`) и `util-linux` (`flock`); в Omarchy они уже есть.

```bash
git clone https://github.com/keshtoim/for-omarchy.git
cd for-omarchy
./install.sh
```

### Удаление

```bash
systemctl --user disable --now omarchy-local-wallpapers.service
rm -f ~/.local/bin/omarchy-local-wallpapers-sync \
      ~/.local/bin/omarchy-local-wallpapers-watch \
      ~/.config/systemd/user/omarchy-local-wallpapers.service \
      ~/.config/omarchy/hooks/theme-set.d/20-link-local-wallpapers
systemctl --user daemon-reload
```

Ссылки `local-Pictures-Wallpaper-*` в `~/.config/omarchy/backgrounds/*/` после этого можно удалить вручную.

## Плавные анимации окон

Делает сворачивание в док (`SUPER + M`), восстановление из него и разворачивание/изменение размера окон заметно плавными в Hyprland 0.57+.

### Что делает

- `hypr-animations.lua` — кривые `winSmooth` (ease-out без резкого старта) и `winGlide` (критически затухающая пружина без отскока), а также листы `windows`, `windowsMove`, `windowsIn`, `windowsOut`, `fade`, `fadeIn`, `fadeOut`, `specialWorkspace`, `workspaces`. Сворачивание в док в Omarchy — это перенос окна в `special:minimized`, поэтому важны именно `fadeOut`/`fadeIn` и `windowsMove`.
- Устанавливается в `~/.config/hypr/animations.lua` и подключается строкой `require("hypr.animations")` в `~/.config/hypr/hyprland.lua` сразу после `require("hypr.looknfeel")` — после дефолтов Omarchy, но до тумблеров, чтобы переключатель «анимации» продолжал работать.
- `install.sh` дополнительно выполняет `omarchy toggle animations on`: тумблер `no-animations.lua` загружается последним и иначе перекрывает `animations.enabled = true`.

Перезагрузка ноутбука не требуется: `hyprctl reload` применяет правила сразу. Проверить можно так: `hyprctl configerrors`, `hyprctl animations`.

### Удаление

Удалите строку `require("hypr.animations")` из `~/.config/hypr/hyprland.lua`, затем:

```bash
rm -f ~/.config/hypr/animations.lua
hyprctl reload
```
