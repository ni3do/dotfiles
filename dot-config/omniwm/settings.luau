--!strict
-- Shortcuts live in init.luau, the bar's widgets in shell/shell.luau.
local settings: OmniWMSettings = {
    general = {
        defaultLayoutType = "niri",
        ipcEnabled = true,
        workspaceAutoBackAndForth = true, -- the same workspace key again goes back
        restoreReopenedAppWindows = true, -- a reopened app returns to its old place
    },

    -- h/l carry on to the next display at the end of the strip.
    focus = { crossesMonitorAtEdge = true, moveCrossesMonitorAtEdge = true },

    commandPalette = { unifiedSearch = true },

    -- 8 pt everywhere, also around a lone or fullscreen window.
    gaps = {
        size = 8,
        fullscreenUsesOuterGaps = true,
        outer = { left = 8, right = 8, top = 8, bottom = 8 },
    },

    niri = {
        defaultContainerPrimarySpan = 0.5,
        containerPrimarySpanPresets = { 1 / 3, 1 / 2, 2 / 3 },
        edgeGaps = false, -- the outer gaps already cover the screen edges
        moveWindowStacksIntoColumn = false, -- moving swaps columns, stacking has its own keys
        resizeStepPercent = 10,
        edgePeekPercent = 2, -- show a sliver of the next column
        keepStripEndsOnScreen = true, -- no empty space past the last column
    },

    borders = { enabled = true, width = 8, color = { red = 0.776, green = 0.627, blue = 0.965, alpha = 1 } }, -- #c6a0f6

    workspaceBar = { enabled = true, hideEmptyWorkspaces = true },

    -- Empty on purpose: this frees every default shortcut.
    hotkeys = {},

    workspaces = {
        { id = "6E0B0C52-0D0B-4B52-9E0B-6B1B0E1A0001", name = "1", layoutType = "niri", monitorAssignment = { type = "main" } },
        { id = "6E0B0C52-0D0B-4B52-9E0B-6B1B0E1A0002", name = "2", layoutType = "niri", monitorAssignment = { type = "main" } },
        { id = "6E0B0C52-0D0B-4B52-9E0B-6B1B0E1A0003", name = "3", layoutType = "niri", monitorAssignment = { type = "main" } },
        { id = "6E0B0C52-0D0B-4B52-9E0B-6B1B0E1A0004", name = "4", layoutType = "niri", monitorAssignment = { type = "main" } },
        { id = "6E0B0C52-0D0B-4B52-9E0B-6B1B0E1A0005", name = "5", layoutType = "niri", monitorAssignment = { type = "main" } },
        -- Every display needs a workspace of its own; this one is for a second screen.
        { id = "6E0B0C52-0D0B-4B52-9E0B-6B1B0E1A0006", name = "6", layoutType = "niri", monitorAssignment = { type = "secondary" } },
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
