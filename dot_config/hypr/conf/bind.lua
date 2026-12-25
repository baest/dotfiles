local mainMod = "SUPER"
local altMod = "ALT"
local shiftMod = "SHIFT"

local bind_keys = require("conf.helpers.bind_keys")

-- Example binds, see https://wiki.hyprland.org/Configuring/Binds/ for more

bind_keys(hl.dsp.exec_cmd("wezterm"), mainMod, "T")

bind_keys(hl.dsp.window.close(), mainMod, "C")
bind_keys(hl.dsp.exit(), mainMod, "M")

--bind = $mainMod, V, togglefloating
-- bind_keys(hl.dsp.exec_cmd("fuzzel --show drun"), mainMod, "r")
--
local ipc = "noctalia msg"
bind_keys(hl.dsp.exec_cmd(ipc .. " panel-toggle launcher"), mainMod, "Space")
bind_keys(hl.dsp.exec_cmd(ipc .. " panel-toggle launcher"), mainMod, "r")
-- bind_keys(hl.dsp.exec_cmd(ipc .. " panel-toggle control-center"), mainMod, "S")
bind_keys(hl.dsp.exec_cmd(ipc .. " settings-toggle"), mainMod, "comma")
bind_keys(hl.dsp.exec_cmd(ipc .. " panel-toggle session"), mainMod, "Q")
-- bind_keys(hl.dsp.exec_cmd("qs -c noctalia-shell ipc call launcher toggle"), mainMod, "r")

bind_keys(hl.dsp.exec_cmd("~/.config/hypr/scripts/lockscreen.sh"), mainMod, shiftMod, "l")
bind_keys(
	hl.dsp.exec_cmd("cliphist list | fuzzel --dmenu | cliphist decode | wl-copy  && wtype -M ctrl -M shift v"),
	mainMod,
	"v"
)
-- disabled since win+h is repurposed
--bind_keys(hl.dsp.exec_cmd("hdrop -p top -g 20 -- foot --app-id hdrop"), mainMod, "h")

-- Screenshot a window
bind_keys(hl.dsp.exec_cmd("hyprshot -m window"), mainMod, shiftMod, "PRINT")

-- Screenshot a region
bind_keys(hl.dsp.exec_cmd("hyprshot -m region"), "PRINT")
bind_keys(hl.dsp.exec_cmd("hyprshot -m region"), mainMod, altMod, "p")

-- Move focus with mainMod + arrow keys
bind_keys(hl.dsp.window.cycle_next(), mainMod, "up")
bind_keys(hl.dsp.window.cycle_next({ next = false }), mainMod, "down")
bind_keys(hl.dsp.focus({ workspace = "m-1" }), mainMod, "left")
bind_keys(hl.dsp.focus({ workspace = "m+1" }), mainMod, "right")

-- Move focus with mainMod + hjkl keys
bind_keys(hl.dsp.window.cycle_next(), mainMod, "k")
bind_keys(hl.dsp.window.cycle_next({ next = false }), mainMod, "j")
bind_keys(hl.dsp.focus({ workspace = "m-1" }), mainMod, "h")
bind_keys(hl.dsp.focus({ workspace = "m+1" }), mainMod, "l")

-- focus switch, bind SUPER, alt to hjkl and arrows
local vim_keys = { left = "h", down = "j", up = "k", right = "l" }
for dir, vim_key in pairs(vim_keys) do
    bind_keys(hl.dsp.focus({ direction = dir }), mainMod, altMod, dir)
    bind_keys(hl.dsp.focus({ direction = dir }), mainMod, altMod, vim_key)
end

for i = 1, 10 do
	local key = i % 10 -- 10 maps to key 0
	-- Switch workspaces with mainMod + [0-9]
	bind_keys(hl.dsp.focus({ workspace = i }), mainMod, key)
	-- Move active window to a workspace with mainMod + SHIFT + [0-9]
	bind_keys(hl.dsp.window.move({ workspace = i }), mainMod, shiftMod, key)
end

-- Move active window to another workspace
bind_keys(hl.dsp.window.move({ workspace = "e-1" }), mainMod, shiftMod, "left")
bind_keys(hl.dsp.window.move({ workspace = "e+1" }), mainMod, shiftMod, "right")

-- Move active workspace to monitor
bind_keys(hl.dsp.workspace.move({ monitor = "-1" }), mainMod, altMod, shiftMod, "left")
bind_keys(hl.dsp.workspace.move({ monitor = "+1" }), mainMod, altMod, shiftMod, "right")

-- Example special workspace (scratchpad)
bind_keys(hl.dsp.workspace.toggle_special("magic"), mainMod, "S")
bind_keys(hl.dsp.window.move({ workspace = "special:magic" }), mainMod, shiftMod, "S")

-- Scroll through existing workspaces with mainMod + scroll
bind_keys(hl.dsp.focus({ workspace = "e+1" }), mainMod, "mouse_down")
bind_keys(hl.dsp.focus({ workspace = "e-1" }), mainMod, "mouse_up")

-- Move/resize windows with mainMod + LMB/RMB and dragging
bind_keys(hl.dsp.window.drag(), mainMod, "mouse:272", { mouse = true })
bind_keys(hl.dsp.window.resize(), mainMod, "mouse:273", { mouse = true })
