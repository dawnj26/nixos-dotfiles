hl.window_rule({
    name = "Suppress Maximize",
    match = {
        class = ".*",
    },
    suppress_event = "maximize",
})

hl.window_rule({
    match = { class = "dev.noctalia.Noctalia" },
    float = true,
    size = {
        "(monitor_w * 0.70)",
        "(monitor_h * 0.90)",
    },
})

hl.window_rule({
    name = "XDG Portal",
    match = {
        class = "xdg-desktop-portal-gtk|xdg-desktop-portal-kde",
    },
    float = true,
    center = true,
    size = {
        "(monitor_w * 0.70)",
        "(monitor_h * 0.90)",
    },
})

hl.window_rule({
    name = "File Dialogs",
    match = {
        title = ".*(Open|Save|Save As|Import|Export|Choose|Select|Browse|Folder|Directory).*",
    },
    float = true,
    center = true,
    size = {
        "(monitor_w * 0.70)",
        "(monitor_h * 0.90)",
    },
})

hl.window_rule({
    name = "Zed Settings",
    match = {
        class = "dev\\.zed\\.Zed",
        title = ".*Settings.*",
    },
    float = true,
    center = true,
    size = {
        "(monitor_w * 0.70)",
        "(monitor_h * 0.90)",
    },
})

hl.window_rule({
    name = "float-thunar-dialogs",
    match = {
        class = "^(thunar)$",
        title = "^(Rename.*|Properties|Confirm to replace files|Create.*|Trash|Authentication)",
    },
    float = true,
    center = true,
})

hl.window_rule({
    match = { title = "Hades" }, immediate = true
})
