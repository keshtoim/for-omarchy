-- Плавные анимации сворачивания и разворачивания окон для Omarchy (Hyprland 0.57+).
-- Подключается из ~/.config/hypr/hyprland.lua после require("hypr.looknfeel"),
-- чтобы перекрыть дефолты Omarchy, но оставить приоритет у тумблеров анимаций.

hl.config({
  animations = {
    enabled = true,
  },
})

-- Плавная кривая (ease-out): заметное движение без рывка в начале.
-- Точки {0.05, 0.9}, {0.1, 1.0} проходят ~50% пути за первый кадр (16 мс),
-- из-за чего анимация выглядит почти мгновенной.
hl.curve("winSmooth", {
  type = "bezier",
  points = { { 0.22, 0.61 }, { 0.36, 1.0 } },
})

-- Мягкая критически затухающая пружина без отскока для геометрии окна.
hl.curve("winGlide", {
  type = "spring",
  mass = 1,
  stiffness = 180,
  damping = 26.8,
})

-- speed задаётся в децисекундах (100 мс = 1.0).
-- Геометрия окна: разворачивание / сворачивание / изменение размера.
hl.animation({ leaf = "windows", enabled = true, speed = 5, bezier = "winSmooth" })
hl.animation({ leaf = "windowsMove", enabled = true, speed = 5, spring = "winGlide" })

-- Открытие и закрытие окна.
hl.animation({ leaf = "windowsIn", enabled = true, speed = 5, bezier = "winSmooth", style = "popin 90%" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 3.5, bezier = "winSmooth", style = "popin 90%" })

-- Плавное проявление/исчезновение при переносе окна в special:minimized и обратно
-- (SUPER + M сворачивает окно в док именно так).
hl.animation({ leaf = "fade", enabled = true, speed = 4, bezier = "winSmooth" })
hl.animation({ leaf = "fadeIn", enabled = true, speed = 3.5, bezier = "winSmooth" })
hl.animation({ leaf = "fadeOut", enabled = true, speed = 3, bezier = "winSmooth" })

-- Сворачивание в док и восстановление из него.
-- In/Out для Quake-консоли задаёт default.hypr.qconsole, их не перекрываем.
hl.animation({ leaf = "specialWorkspace", enabled = true, speed = 4, bezier = "winSmooth", style = "slidefadevert 60%" })

hl.animation({ leaf = "workspaces", enabled = true, speed = 5, bezier = "winSmooth", style = "slide" })
