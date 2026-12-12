require("config/variables")



local ipc = "noctalia msg "

local mainMod = "SUPER"
local secondaryMod = "SHIFT"
local tertiaryMod = "CTRL"


-- Launch programs
hl.bind(mainMod .. " + RETURN", hl.dsp.exec_cmd(Terminal), { description = "Open assigned Terminal" })
hl.bind(tertiaryMod .. " + F", hl.dsp.exec_cmd(Terminal .. " -e tmux-sessionizer"))

hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(FileManager), { description = "Open assigned file manager" })

hl.bind(mainMod .. " + S", hl.dsp.exec_cmd(ipc .. "panel-toggle control-center"),
    { description = "Open assigned file manager" })

hl.bind(mainMod .. " + R", hl.dsp.exec_cmd(ipc .. "panel-toggle launcher"), { description = "Open assigned Menu" })

hl.bind(mainMod .. " + W", hl.dsp.exec_cmd(ipc .. "panel-toggle wallpaper"), { description = "Open assigned Menu" })

hl.bind(mainMod .. " + " .. secondaryMod .. " + S", hl.dsp.exec_cmd(ipc .. "screenshot region"),
    { description = "Open assigned file manager" })

hl.bind(mainMod .. " + " .. secondaryMod .. " + T", hl.dsp.window.float())

hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen({ "fullscreen", "toggle", "true", activewindow }),
    { description = "Open assigned file manager" })

hl.bind(mainMod .. " + T", hl.dsp.exec_cmd(ipc .. "panel-toggle noctalia/timer:panel"), { description = "Open Timer" })
hl.bind(mainMod .. " + " .. secondaryMod .. " + R", hl.dsp.exec_cmd(ipc .. "plugin noctalia/timer:panel [:default] pause"), { description = "Open Timer" })

-- Screenshot bind
hl.bind(mainMod .. " + " .. tertiaryMod .. " + S", hl.dsp.exec_cmd("pkill slurp || (slurp | grim -g - - | wl-copy)"), { description = "Take a screenshot within a region"})


-- Kill windows
hl.bind(mainMod .. " + C", hl.dsp.window.close(), { description = "Kill focused window" })


-- Move focus directionally, Move window directionally
local vimDirection = { "H", "J", "K", "L" }
local relDirection = { "left", "down", "up", "right" }

for dir = 1, 4 do
    hl.bind(mainMod .. " + " .. vimDirection[dir], hl.dsp.focus({ direction = relDirection[dir] }),
        { description = "Move focus " .. relDirection[dir] })
    hl.bind(mainMod .. " + " .. secondaryMod .. " + " .. vimDirection[dir],
        hl.dsp.window.move({ direction = relDirection[dir] }), { description = "Move window " .. relDirection[dir] })
end


-- Focus specific workspace, Move window to specific workspace
for ws = 1, 9 do
    local wsStr = tostring(ws)
    hl.bind(mainMod .. " + " .. wsStr, hl.dsp.focus({ workspace = ws }), { description = "Focus workspace " .. wsStr })
    hl.bind(mainMod .. " + " .. secondaryMod .. " + " .. wsStr, hl.dsp.window.move({ workspace = ws, follow = true }),
        { description = "Move window to workspace " .. wsStr })
end

-- Resize windows
local resizeDirs = { { -10, 0 }, { 0, 10 }, { 0, -10 }, { 10, 0 } }
local arrowKeys = { "Left", "Down", "Up", "Right" }

for n, resizeDir in ipairs(resizeDirs) do
    hl.bind(mainMod .. " + " .. arrowKeys[n],
        hl.dsp.window.resize({ x = resizeDir[1], y = resizeDir[2], relative = true, window = "activewindow" }),
        { description = "Resize window " .. tostring(resizeDir) })
end


-- Drag floating binds
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })



-- Lock Screen
hl.bind(mainMod ..  " + " .. tertiaryMod .. " + L", hl.dsp.exec_cmd("noctalia msg session lock"))
hl.bind(mainMod ..  " + " .. tertiaryMod .. " + E", hl.dsp.exec_cmd("noctalia msg session logout"))


hl.bind(mainMod .. " + D", hl.dsp.workspace.toggle_special("chat"))
hl.bind(mainMod .. " + " .. secondaryMod .. " + D", hl.dsp.window.move({ workspace = "special:chat", follow = false }))
