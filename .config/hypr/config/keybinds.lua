local mainMod = "SUPER"

local browser = "zen-browser"
local term = "foot"
local menu = "fuzzel"
local rss_feed = "newsboat"
local music_player = "ncmpcpp"
local music_ctrl = "mpc"

hl.bind(mainMod .. " + Return", hl.dsp.exec_cmd(term))
hl.bind(mainMod .. " + SHIFT + Return", hl.dsp.exec_cmd("tmux-launcher"))

hl.bind(mainMod .. " + C", hl.dsp.window.close())
hl.bind(mainMod .. " + P", hl.dsp.window.pseudo())
hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen({ action = "toggle" }))
hl.bind(mainMod .. " + V", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + SHIFT + Q", hl.dsp.exit())
hl.bind(mainMod .. " + SHIFT + SPACE", hl.dsp.exec_cmd(menu))
hl.bind(mainMod .. " + SHIFT + X", hl.dsp.exec_cmd("hyprlock"))
hl.bind(mainMod .. " + ALT + P", hl.dsp.window.pin({ action = "toggle" }))
hl.bind(mainMod .. " + Tab", hl.dsp.focus({ workspace = "previous" }), { repeating = true })

hl.bind("ALT + U", hl.dsp.exec_cmd("menuunicode"))
hl.bind("ALT + P", hl.dsp.exec_cmd("menupass"))
hl.bind("ALT + D", hl.dsp.exec_cmd(term .. " -D ~/files/Dev"))
hl.bind("ALT + S", hl.dsp.exec_cmd("grimblast save output"))
hl.bind("ALT + SHIFT + S", hl.dsp.exec_cmd("grimblast save area"))
hl.bind("ALT + CONTROL + S", hl.dsp.exec_cmd("grimblast copy area -"))
hl.bind("ALT + SHIFT + P", hl.dsp.exec_cmd("menupassotp"))
hl.bind("CTRL + SHIFT + W", hl.dsp.exec_cmd(browser))
hl.bind("CTRL + SHIFT + N", hl.dsp.exec_cmd(term .. " '" .. rss_feed .. "'"))
hl.bind("CTRL + ALT + P", hl.dsp.exec_cmd(term .. " '" .. music_player .. "'"))
hl.bind("CTRL + F11", hl.dsp.exec_cmd("doas mecc cooler-boost toggle"))

-- TODO: Fix layout change
-- bind = $mainMod, D, exec, hyprctl keyword general:layout "dwindle"
-- bind = $mainMod, M, exec, hyprctl keyword general:layout "master"
hl.bind(mainMod .. " + D", function()
    hl.dsp.layout("dwindle")
end)
hl.bind(mainMod .. " + M", function()
    hl.dsp.layout("master")
end)

hl.bind(mainMod .. " + H", hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + J", hl.dsp.focus({ direction = "down" }))
hl.bind(mainMod .. " + K", hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + L", hl.dsp.focus({ direction = "right" }))
-- hl.bind(mainMod .. " + J", hl.dsp.layout("cycleprev"))
-- hl.bind(mainMod .. " + K", hl.dsp.layout("cyclenext"))
hl.bind(mainMod .. " + left",           hl.dsp.window.move({ x = -10, y = 0, relative = true}),   { repeating = true })
hl.bind(mainMod .. " + down",           hl.dsp.window.move({ x = 0, y = -10, relative = true}),   { repeating = true })
hl.bind(mainMod .. " + up",             hl.dsp.window.move({ x = 0, y = 10, relative = true}),    { repeating = true })
hl.bind(mainMod .. " + right",          hl.dsp.window.move({ x = 10, y = 0, relative = true}),    { repeating = true })
hl.bind(mainMod .. " + SHIFT + left",   hl.dsp.window.resize({ x = -10, y = 0, relative = true}), { repeating = true })
hl.bind(mainMod .. " + SHIFT + down",   hl.dsp.window.resize({ x = 0, y = -10, relative = true}), { repeating = true })
hl.bind(mainMod .. " + SHIFT + up",     hl.dsp.window.resize({ x = 0, y = 10, relative = true}),  { repeating = true })
hl.bind(mainMod .. " + SHIFT + right",  hl.dsp.window.resize({ x = 10, y = 0, relative = true}),  { repeating = true })
hl.bind(mainMod .. " + ALT + left",     hl.dsp.window.swap({ direction = "l" }))
hl.bind(mainMod .. " + ALT + down",     hl.dsp.window.swap({ direction = "d" }))
hl.bind(mainMod .. " + ALT + up",       hl.dsp.window.swap({ direction = "u" }))
hl.bind(mainMod .. " + ALT + right",    hl.dsp.window.swap({ direction = "r" }))

hl.bind(mainMod .. " + SHIFT + H", hl.dsp.layout("mfact -0.05"))
hl.bind(mainMod .. " + SHIFT + J", hl.dsp.layout("swapprev"))
hl.bind(mainMod .. " + SHIFT + K", hl.dsp.layout("swapnext"))
hl.bind(mainMod .. " + SHIFT + L", hl.dsp.layout("mfact +0.05"))

hl.bind(mainMod .. " + SPACE", hl.dsp.layout("swapwithmaster master"))
hl.bind(mainMod .. " + R", hl.dsp.layout("orientationnext"))
hl.bind(mainMod .. " + SHIFT + R", hl.dsp.layout("orientationprev"))

-- Probably useless since fcitx handles it
hl.bind("CTRL + SHIFT + Return", hl.dsp.exec_cmd("hyprctl switchxkblayout all prev"))
hl.bind("CTRL + ALT + Return", hl.dsp.exec_cmd("hyprctl switchxkblayout all next"))

local fr_keys = {
    "ampersand", "eacute", "quotedbl", "apostrophe", "parenleft",
    "minus", "egrave", "underscore", "ccedilla", "agrave"
}

local true_dvorak_keys = {
    "ampersand", "bracketleft", "braceleft", "parenleft", "plus",
    "equal", "parenright", "braceright", "bracketright", "asterisk"
}

for i = 1, 10 do
    -- local key = i % 10
    -- local key = fr_keys[i]
    local key = true_dvorak_keys[i]
    hl.bind(mainMod .. " + " .. key,            hl.dsp.focus({ workspace = i}))
    hl.bind(mainMod .. " + SHIFT + " .. key,    hl.dsp.window.move({ workspace = i }))
    hl.bind(mainMod .. " + CTRL + " .. key,     hl.dsp.window.move({ workspace = i, follow = false }))
end

hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up",   hl.dsp.focus({ workspace = "e-1" }))

hl.bind(mainMod .. " + Prior",  hl.dsp.exec_cmd("backlightctl +2000"), { locked = true, repeating = true })
hl.bind(mainMod .. " + Next",   hl.dsp.exec_cmd("backlightctl -2000"), { locked = true, repeating = true })

hl.bind("XF86AudioNext",  hl.dsp.exec_cmd(music_ctrl .. " next"),   { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd(music_ctrl .. " toggle"), { locked = true })
hl.bind("XF86AudioPlay",  hl.dsp.exec_cmd(music_ctrl .. " toggle"), { locked = true })
hl.bind("XF86AudioPrev",  hl.dsp.exec_cmd(music_ctrl .. " prev"),   { locked = true })

hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"),  { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),       { locked = true, repeating = true })
hl.bind("XF86AudioMute",        hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),      { locked = true, repeating = true })
hl.bind("XF86AudioMicMute",     hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),    { locked = true, repeating = true })
hl.bind("XF86MonBrightnessUp",  hl.dsp.exec_cmd("backlightctl +2000"),                              { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown",hl.dsp.exec_cmd("backlightctl -2000"),                              { locked = true, repeating = true })

hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })
-- Mouse button 3: 275
-- Mouse button 4: 276

hl.bind("switch:auto-lock", hl.dsp.exec_cmd("hyprlock"), { locked = true })
hl.bind("switch:on:Lid Switch", function()
    hl.timer(function()
        hl.dispatch(hl.dsp.dpms({ action = "enable" }))
        hl.dispatch(hl.dsp.exec_cmd("doas mecc backlight full"))
    end, {timeout = 1000, type = "oneshot"})
end)

hl.bind("switch:off:Lid Switch", function()
    hl.timer(function()
        hl.dispatch(hl.dsp.dpms({ action = "disable" }))
        hl.dispatch(hl.dsp.exec_cmd("doas mecc backlight off"))
    end, {timeout = 1000, type = "oneshot"})
end)
