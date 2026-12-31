-- See-through pills that take on the wallpaper's colour, in the theme's own colours.
local PILL = "background/0.35"
local EDGE = "foreground/0.14"

local skin = require("./skin")({
    capsules = true,
    workspacePill = function(pill, workspace)
        pill.fill = if workspace.focused then "accent/0.3" else nil
        pill.radius = 10
    end,
    workspaceGroup = function(_, pills, _, _, m)
        pills.fill, pills.border, pills.borderWidth = PILL, EDGE, 0.5
        pills.radius, pills.h, pills.pad = m.across / 2, m.across, 4
        return ui.row(pills)
    end,
    commandPalettePanel = function(_, props)
        props.radius = 28
        props.material = "glass"
        props.center = false
        return ui.column(props)
    end,
})

local look = table.clone(skin)
look.bar = function(ctx, props)
    props.fill = props.fill or PILL
    props.border = props.border or EDGE
    return skin.bar(ctx, props)
end

return look
