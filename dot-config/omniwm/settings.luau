--!strict
-- Shortcuts live in init.luau, the bar's widgets in shell/shell.luau.
local settings: OmniWMSettings = {
    general = {
        defaultLayoutType = "dwindle",
        ipcEnabled = true,
        workspaceAutoBackAndForth = true, -- the same workspace key again goes back
        restoreReopenedAppWindows = true, -- a reopened app returns to its old place
    },

    -- h/l carry on to the next display at the edge of the screen.
    focus = { crossesMonitorAtEdge = true, moveCrossesMonitorAtEdge = true },

    commandPalette = { unifiedSearch = true },

    -- Wider than the border, so wallpaper shows around every window,
    -- also a lone or fullscreen one.
    gaps = {
        size = 10,
        fullscreenUsesOuterGaps = true,
        outer = { left = 10, right = 10, top = 10, bottom = 10 },
    },

    dwindle = { resizeStepPercent = 10 },

    borders = { enabled = true, width = 3, color = { red = 0.478, green = 0.635, blue = 0.969, alpha = 1 } }, -- set by the `theme` command

    workspaceBar = {
        enabled = true,
        hideEmptyWorkspaces = true,
        hideInNativeFullscreen = true, -- e.g. a fullscreen video
    },

    -- A column that slides in from the right over any workspace. Uses the Ghostty config.
    quakeTerminal = { position = "right", widthPercent = 40, heightPercent = 100 },

    -- Only the keys inside search; naming no others frees every default shortcut.
    hotkeys = {
        { id = "palette.topHit.1", binding = "Option+A" },
        { id = "palette.topHit.2", binding = "Option+S" },
        { id = "palette.topHit.3", binding = "Option+D" },
    },

    workspaces = {
        { id = "6E0B0C52-0D0B-4B52-9E0B-6B1B0E1A0001", name = "1", layoutType = "default", monitorAssignment = { type = "main" } },
        { id = "6E0B0C52-0D0B-4B52-9E0B-6B1B0E1A0002", name = "2", layoutType = "default", monitorAssignment = { type = "main" } },
        { id = "6E0B0C52-0D0B-4B52-9E0B-6B1B0E1A0003", name = "3", layoutType = "default", monitorAssignment = { type = "main" } },
        { id = "6E0B0C52-0D0B-4B52-9E0B-6B1B0E1A0004", name = "4", layoutType = "default", monitorAssignment = { type = "main" } },
        { id = "6E0B0C52-0D0B-4B52-9E0B-6B1B0E1A0005", name = "5", layoutType = "default", monitorAssignment = { type = "main" } },
        -- Every display needs a workspace of its own; this one is for a second screen.
        { id = "6E0B0C52-0D0B-4B52-9E0B-6B1B0E1A0006", name = "6", layoutType = "default", monitorAssignment = { type = "secondary" } },
    },

    appRules = {
        { bundleId = "com.spotify.client", assignToWorkspace = "5" },
        { bundleId = "ru.keepcoder.Telegram", layout = "float" },
        { bundleId = "net.whatsapp.WhatsApp", layout = "float" },
        { bundleId = "com.apple.finder", layout = "float" },
        { bundleId = "com.nordvpn.macos", layout = "float" },
        { bundleId = "com.superduper.superwhisper", layout = "float" },
        { bundleId = "", appNameSubstring = "camera", layout = "float" },
    },
}

return settings
