require("config/variables")

local size = tostring(CursorSize)
hl.env("XCURSOR_SIZE", size)
hl.env("HYPRCURSOR_SIZE", size)
