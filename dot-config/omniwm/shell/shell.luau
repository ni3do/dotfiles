return {
    profile = "default",
    profiles = {
        default = {
            theme = "catppuccin",
            leading = { "omniwm", "workspaces", "scratchpads", "active-window" },
            center = { "media" },
            trailing = { "stats", "volume", "wifi", "battery", "weather", "clock" },
            -- Left of the notch, so the right side has room for the stats.
            workspaceBar = { fullWidthNotchMode = "leftOfNotch" },
        },
    },
    weather = { city = "Zurich", units = "celsius" },
}
