hl.on("hyprland.start", function ()
    hl.exec_cmd("noctalia")
    hl.exec_cmd("ghostty", { workspace = "1 silent" })
    hl.exec_cmd("firefox", { workspace = "2 silent" })
    hl.exec_cmd("discord", { workspace = "6 silent" })
end)


-- Startup specific window rules

-- DISCORD
hl.window_rule({
    name = "discord-to-chat",
    match = { class = "^(discord|vesktop)$" },
    workspace = "special:chat silent"
})
