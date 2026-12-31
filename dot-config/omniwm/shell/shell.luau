-- Background apps shown in the bar while they run. Click opens the app's own menu.
local backgroundApps = {
    "com.nextcloud.desktopclient",
    "com.nordvpn.macos",
    "io.tailscale.ipn.macos",
    "com.docker.docker",
    "com.superduper.superwhisper",
    "com.pais.handy",
    "pro.betterdisplay.BetterDisplay",
    "com.crystalidea.macsfancontrol",
}

local trailing = {}
local priority = { "workspaces", "clock", "stats", "battery", "volume", "wifi" } -- the rest gives way first
local widgets: { [string]: any } = {
    workspaces = { indicator = "underline" },
}
for index, bundle in ipairs(backgroundApps) do
    local name = "status-item@" .. index
    table.insert(trailing, name)
    table.insert(priority, name)
    widgets[name] = { bundleID = bundle, display = "icon_only", clickMode = "native", hideWhenInactive = true }
end
for _, name in ipairs({ "stats", "volume", "wifi", "battery", "clock" }) do
    table.insert(trailing, name)
end

return {
    profile = "default",
    profiles = {
        default = {
            theme = "catppuccin-pills",
            workspaceBar = {
                -- No bar, only pills floating over the wallpaper.
                transparentBackground = true,
                showItemBackgrounds = true,
                -- Left of the notch, so the right side has room for the rest.
                fullWidthNotchMode = "leftOfNotch",
            },
            leading = { "omniwm", "workspaces", "scratchpads", "active-window", "weather" },
            center = { "media" },
            trailing = trailing,
            priority = priority,
            widgets = widgets,
        },
    },
    weather = { city = "Zurich", units = "celsius" },
}
