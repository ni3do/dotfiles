-- The menu bar icons of running background apps, without Apple's own.
local look = require("../lib/look")

function render(ctx: Context)
    local scale = look.scale(ctx)
    local row: { [any]: any } = { gap = 0 }
    local seen: { [string]: boolean } = {}
    for _, item in ipairs(ctx.data.statusItems and ctx.data.statusItems.items or {}) do
        local bundle = item.bundle
        local own = string.find(bundle, "^com%.apple%.") or bundle == "com.barut.OmniWM"
        if item.running and not own and not seen[bundle] then
            seen[bundle] = true
            row[#row + 1] = look.bar(ctx, {
                key = bundle,
                help = item.name,
                onClick = "status-item activate " .. bundle .. "#" .. tostring(item.ordinal) .. " native 1",
                ui.icon{ app = bundle, w = 18 * scale, h = 18 * scale, placeholder = "app.dashed" },
            })
        end
    end
    if #row == 0 then
        return ui.box{ w = 0, h = 0 }
    end
    return ui.row(row)
end
