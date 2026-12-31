return {
    profile = "default",
    profiles = {
        default = {
            theme = "catppuccin",
            -- The bar ends at the notch. The macOS menu bar keeps the right side,
            -- so app icons, Wi-Fi, battery and clock stay there.
            workspaceBar = { fullWidth = false, notchMode = "fillLeftOfNotch" },
            leading = { "omniwm", "app-menu", "workspaces", "scratchpads" },
            center = { "media" },
            trailing = { "stats", "weather" },
        },
    },
    weather = { city = "Zurich", units = "celsius" },
}
