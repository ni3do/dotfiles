--!strict
local wm = omniwm
local map = wm.keymap.set

-- Focus: h/l walk along the columns, j/k within one.
map("Option+H", wm.cmd.focus("left"))
map("Option+J", wm.cmd.focus("down"))
map("Option+K", wm.cmd.focus("up"))
map("Option+L", wm.cmd.focus("right"))

-- Move: h/l move the whole column, j/k reorder the windows in it.
map("Option+Shift+H", wm.cmd.moveColumn("left"))
map("Option+Shift+J", wm.cmd.move("down"))
map("Option+Shift+K", wm.cmd.move("up"))
map("Option+Shift+L", wm.cmd.moveColumn("right"))

-- Stack a window into the column beside it, or pull it back out.
map("Option+Shift+Left Arrow", wm.cmd.consumeOrExpelWindowLeft())
map("Option+Shift+Right Arrow", wm.cmd.consumeOrExpelWindowRight())

-- Column size and shape.
map("Option+Slash", wm.cmd.cycleSize("forward"))
map("Option+Shift+Slash", wm.cmd.toggleContainerFullPrimarySpan())
map("Option+Comma", wm.cmd.toggleColumnTabbed())
map("Option+Shift+Minus", wm.cmd.setContainerPrimarySpan("-10%"))
map("Option+Shift+Equal", wm.cmd.setContainerPrimarySpan("+10%"))
map("Control+Option+Shift+F", wm.cmd.toggleFullscreen())
map("Control+Option+F", wm.cmd.toggleFocusedWindowFloating())

-- Workspaces 1 to 5 on the home row.
for index, key in { "A", "S", "D", "F", "G" } do
    map("Option+" .. key, wm.cmd.switchWorkspace(index))
    map("Option+Shift+" .. key, wm.cmd.moveToWorkspace(index))
end
map("Option+Tab", wm.cmd.switchWorkspace("back-and-forth"))

-- Send the workspace to the next display, wrapping around.
map("Option+Shift+Tab", function(ctx: ConfigContext)
    local monitors, placement = ctx.monitors, ctx.placement
    if not monitors or not placement or #monitors < 2 then
        return
    end
    for index, monitor in monitors do
        local target = monitors[index % #monitors + 1]
        local from, to = monitor.frame, target.frame
        if monitor.id == placement.display and from and to then
            local dx = (to.x + to.width / 2) - (from.x + from.width / 2)
            local dy = (to.y + to.height / 2) - (from.y + from.height / 2)
            local direction: "left" | "right" | "up" | "down" = if math.abs(dx) >= math.abs(dy)
                then (if dx > 0 then "right" else "left")
                else (if dy > 0 then "up" else "down")
            wm.dispatch("workspace", "move-to-monitor", placement.workspace, direction, { force = true })
            return
        end
    end
end, { reads = { "monitors", "placement", "frames" }, label = "Workspace to next display" })

-- Apps.
map("Option+T", wm.act.openApp("com.mitchellh.ghostty"))
map("Option+B", wm.act.openApp("com.apple.Safari"))
map("Option+M", wm.act.openApp("com.spotify.client"))

-- See everything, find anything.
map("Option+O", wm.cmd.toggleOverview())
map("Option+P", wm.cmd.openCommandPalette())

-- Service mode: one key, then back to normal. Escape leaves it.
map("Option+Shift+Semicolon", wm.keymap.mode("service", { oneShot = true }))
map("R", wm.cmd.balanceSizes(), { mode = "service", label = "Reset sizes" })
map("F", wm.cmd.toggleFocusedWindowFloating(), { mode = "service", label = "Float or tile" })
map("Delete", function(ctx: ConfigContext)
    local windows = ctx.workspaceWindows
    if not windows or not ctx.windowId then
        return
    end
    for _, window in windows do
        if window.id ~= ctx.windowId then
            wm.dispatch("window", "close", window.id)
        end
    end
end, { mode = "service", label = "Close the others", reads = { "workspaceWindows" } })
