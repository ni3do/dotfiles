return {
    profile = "default",
    profiles = {
        default = {
            theme = "catppuccin",
            workspaceBar = {
                barFill = "background",
                -- Left of the notch, so the right side has room for the rest.
                fullWidthNotchMode = "leftOfNotch",
            },
            leading = { "omniwm", "workspaces", "scratchpads", "active-window" },
            center = { "media" },
            trailing = { "background-apps", "stats", "volume", "wifi", "battery", "weather", "clock" },
            priority = { "workspaces", "clock", "background-apps", "battery", "wifi", "volume", "omniwm", "stats", "scratchpads", "active-window", "weather", "media" },
        },
    },
    weather = { city = "Zurich", units = "celsius" },
}
