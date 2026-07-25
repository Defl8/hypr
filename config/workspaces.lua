require("config/variables")

-- Workspace definitions
for i = 1, 10 do
    local ws = i % 10
    if ws <= 5 then
        hl.workspace_rule({ workspace = tostring(ws), monitor = MainMonitor })
    else
        hl.workspace_rule({ workspace = tostring(ws), monitor = SecondaryMonitor })
    end
end


local suppressMaximizeRule = hl.window_rule({
    -- Ignore maximize requests from all apps. You'll probably like this.
    name           = "suppress-maximize-events",
    match          = { class = ".*" },

    suppress_event = "maximize",
})
-- suppressMaximizeRule:set_enabled(false)


hl.window_rule({
    -- Fix some dragging issues with XWayland
    name     = "fix-xwayland-drags",
    match    = {
        class      = "^$",
        title      = "^$",
        xwayland   = true,
        float      = true,
        fullscreen = false,
        pin        = false,
    },

    no_focus = true,
})
