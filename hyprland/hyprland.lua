
-- ============================================================
-- HYPRLAND CONFIGURATION
-- ============================================================

-- Программы
local terminal = "kitty"
local fileManager = "thunar"
local menu = "wofi --show drun --allow-images --prompt Applications"
local bar = "waybar"

local mainMod = "SUPER"

-- ============================================================
-- МОНИТОР
-- ============================================================

hl.monitor({
    output = "",
    mode = "preferred",
    position = "auto",
    scale = 1,
})

-- ============================================================
-- ПЕРЕМЕННЫЕ ОКРУЖЕНИЯ
-- ============================================================

hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")

-- ============================================================
-- АВТОЗАПУСК
-- ============================================================

hl.on("hyprland.start", function()
    hl.exec_cmd(bar)

    -- Дополнительные программы:
    -- hl.exec_cmd("mako")
    -- hl.exec_cmd("hyprpaper")
end)

-- ============================================================
-- ВНЕШНИЙ ВИД И ПОВЕДЕНИЕ
-- ============================================================

hl.config({
    general = {
        gaps_in = 4,
        gaps_out = 8,
        border_size = 2,
    },

    decoration = {
        rounding = 6,
    },

    input = {
        kb_layout = "us,ru",
        kb_options = "grp:alt_shift_toggle",
        follow_mouse = 1,
    },

    cursor = {
        no_hardware_cursors = true,
    },
})

-- ============================================================
-- ПЛАВАЮЩИЕ ОКНА
-- ============================================================

hl.window_rule({
    match = {
        class = ".*",
    },
    float = true,
})

-- ============================================================
-- ГОРЯЧИЕ КЛАВИШИ
-- ============================================================

-- Запуск терминала
hl.bind(
    mainMod .. " + Return",
    hl.dsp.exec_cmd(terminal)
)

-- Файловый менеджер
hl.bind(
    mainMod .. " + E",
    hl.dsp.exec_cmd(fileManager)
)

-- Меню приложений
hl.bind(
    "Super_L",
    hl.dsp.exec_cmd(menu),
    { release = true }
)

hl.bind(
    mainMod .. " + SPACE",
    hl.dsp.exec_cmd(menu)
)

-- ============================================================
-- УПРАВЛЕНИЕ ОКНАМИ
-- ============================================================

-- Закрытие окна
hl.bind(
    "ALT + F4",
    hl.dsp.window.close()
)

hl.bind(
    mainMod .. " + Q",
    hl.dsp.window.close()
)

-- Полноэкранный режим
hl.bind(
    mainMod .. " + F",
    hl.dsp.window.fullscreen()
)

-- Переключение плавающего режима
hl.bind(
    mainMod .. " + V",
    hl.dsp.window.float({ action = "toggle" })
)

-- ============================================================
-- ПЕРЕКЛЮЧЕНИЕ ОКОН
-- ============================================================

hl.bind("ALT + Tab", function()
    hl.dispatch(hl.dsp.window.cycle_next())
    hl.dispatch(hl.dsp.window.alter_zorder({
        mode = "top",
    }))
end)

-- ============================================================
-- УПРАВЛЕНИЕ МЫШЬЮ
-- ============================================================

-- Super + левая кнопка: перемещение окна
hl.bind(
    mainMod .. " + mouse:272",
    hl.dsp.window.drag(),
    { mouse = true }
)

-- Super + правая кнопка: изменение размера
hl.bind(
    mainMod .. " + mouse:273",
    hl.dsp.window.resize(),
    { mouse = true }
)

-- ============================================================
-- РАБОЧИЕ СТОЛЫ
-- ============================================================

for i = 1, 5 do

    -- Переключение рабочего стола
    hl.bind(
        mainMod .. " + " .. i,
        hl.dsp.focus({ workspace = i })
    )

    -- Перемещение окна на рабочий стол
    hl.bind(
        mainMod .. " + SHIFT + " .. i,
        hl.dsp.window.move({ workspace = i })
    )

end

-- ============================================================
-- ВЫХОД ИЗ HYPRLAND
-- ============================================================

hl.bind(
    mainMod .. " + M",
    hl.dsp.exit()
)
