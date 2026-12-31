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

    -- 8 pt everywhere, also around a lone or fullscreen window.
    gaps = {
        size = 8,
        fullscreenUsesOuterGaps = true,
        outer = { left = 8, right = 8, top = 8, bottom = 8 },
    },

    dwindle = { resizeStepPercent = 10 },

    borders = { enabled = true, width = 8, color = { red = 0.776, green = 0.627, blue = 0.965, alpha = 1 } }, -- #c6a0f6

    -- "normal" lets the macOS menu bar, with its app icons, slide over this bar
    -- when the pointer touches the top edge.
    workspaceBar = { enabled = true, hideEmptyWorkspaces = true, windowLevel = "normal" },

    -- Slides down over any workspace. Uses the Ghostty config.
    quakeTerminal = { position = "top", widthPercent = 100, heightPercent = 50 },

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
