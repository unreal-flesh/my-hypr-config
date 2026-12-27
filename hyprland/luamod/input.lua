---------------
---- INPUT ----
---------------

hl.config({
    input = {
        kb_layout  = "latam",
        kb_variant = "",
        kb_model   = "",
        kb_options = "",
        kb_rules   = "",

        follow_mouse = 1,

        sensitivity = -0.2, -- -1.0 - 1.0, 0 means no modification.
	
        touchpad = {
            natural_scroll = true,
        },
    },
	cursor = {
	no_warps = true,
    },

})

hl.gesture({
    fingers = 3,
    direction = "vertical",
    action = "workspace"
})

-- Example per-device config
-- See https://wiki.hypr.land/Configuring/Advanced-and-Cool/Devices/ for more
hl.device({
    name        = "epic-mouse-v1",
    sensitivity = 0,
})


-- ~/.config/hypr/hyprland.lua

-- Arrancar hyprsunset al iniciar Hyprland
hl.on("hyprland.start", function()
    hl.dispatch(hl.dsp.exec_cmd("hyprsunset"))
end)

-- Filtro nocturno: SUPER + P lo prende o lo apaga
local nightlight = false
local NIGHT_TEMP = 4500  -- ajústalo a tu gusto (más bajo = más amarillo)

hl.bind("SUPER + P", function()
    nightlight = not nightlight
    if nightlight then
        hl.dispatch(hl.dsp.exec_cmd("hyprctl hyprsunset temperature " .. NIGHT_TEMP))
    else
        hl.dispatch(hl.dsp.exec_cmd("hyprctl hyprsunset identity"))
    end
end)
