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

local trailing, widgets = {}, {}
for index, bundle in ipairs(backgroundApps) do
    local name = "status-item@" .. index
    table.insert(trailing, name)
    widgets[name] = { bundleID = bundle, display = "icon_only", clickMode = "native", hideWhenInactive = true }
end
for _, name in ipairs({ "stats", "volume", "wifi", "battery", "weather", "clock" }) do
    table.insert(trailing, name)
end

return {
    profile = "default",
    profiles = {
        default = {
            theme = "catppuccin",
            workspaceBar = {
                solidBlackBackground = true, -- hides the notch
                -- Left of the notch, so the right side has room for the rest.
                fullWidthNotchMode = "leftOfNotch",
            },
            leading = { "omniwm", "workspaces", "scratchpads", "active-window" },
            center = { "media" },
            trailing = trailing,
            widgets = widgets,
        },
    },
    weather = { city = "Zurich", units = "celsius" },
}
