local mainMod = "SUPER"
local altMod = "ALT"
local shiftMod = "SHIFT"
-- Example binds, see https://wiki.hyprland.org/Configuring/Binds/ for more

hl.bind(mainMod .. " + " .. "T", hl.dsp.exec_cmd("wezterm"))

--bind = $mainMod, T, exec, rio
--bind = $mainMod, T, exec, foot
--bind = $mainMod, Q, exec, kitty
hl.bind(mainMod .. " + " .. "C", hl.dsp.window.close())
hl.bind(mainMod .. " + " .. "M", hl.dsp.exit())
--bind = $mainMod, V, togglefloating
-- hl.bind(mainMod .. " + " .. "r", hl.dsp.exec_cmd("fuzzel --show drun"))
local ipc = "noctalia msg"
hl.bind(mainMod .. "+Space", hl.dsp.exec_cmd(ipc .. " panel-toggle launcher"))
hl.bind(mainMod .. "+r", hl.dsp.exec_cmd(ipc .. " panel-toggle launcher"))
-- hl.bind(mainMod .. "+S", hl.dsp.exec_cmd(ipc .. " panel-toggle control-center"))
hl.bind(mainMod .. "+comma", hl.dsp.exec_cmd(ipc .. " settings-toggle"))
hl.bind(mainMod .. "+Q", hl.dsp.exec_cmd(ipc .. " panel-toggle session"))

-- hl.bind(mainMod .. " + " .. "r", hl.dsp.exec_cmd("qs -c noctalia-shell ipc call launcher toggle"))
hl.bind(mainMod .. " + " .. "l", hl.dsp.exec_cmd("~/.config/hypr/scripts/lockscreen.sh"))
hl.bind(
	mainMod .. " + " .. "v",
	hl.dsp.exec_cmd("cliphist list | fuzzel --dmenu | cliphist decode | wl-copy  && wtype -M ctrl -M shift v")
)
-- hl.bind(
-- 	"Control_L&Shift_L" .. " + " .. "v",
-- 	hl.dsp.exec_cmd("cliphist list| head -n 1| cliphist decode| wl-copy && wtype -M ctrl -M shift v")
-- )
hl.bind(mainMod .. " + " .. "h", hl.dsp.exec_cmd("hdrop -p top -g 20 -- foot --app-id hdrop"))

--# Screenshot a window
--bind = $mainMod, PRINT, exec, hyprshot -m window
--# Screenshot a monitor
--bind = , PRINT, exec, hyprshot -m output
-- Screenshot a region
hl.bind(mainMod .. " + " .. altMod .. " + " .. "p", hl.dsp.exec_cmd("hyprshot -m region"))
-- Move focus with mainMod + arrow keys
--bind = $mainMod, left, movefocus, l
--bind = $mainMod, right, movefocus, r

hl.bind(mainMod .. " + " .. "up", hl.dsp.window.cycle_next())
hl.bind(mainMod .. " + " .. "down", hl.dsp.window.cycle_next({ next = false }))
hl.bind(mainMod .. " + " .. "left", hl.dsp.focus({ workspace = "m-1" }))
hl.bind(mainMod .. " + " .. "right", hl.dsp.focus({ workspace = "m+1" }))

-- focus switch
for i, v in ipairs({ "left", "right", "up", "down" }) do
	hl.bind(mainMod .. " + " .. altMod .. " + " .. v, hl.dsp.focus({ direction = v }))
end

for i = 1, 10 do
	local key = i % 10 -- 10 maps to key 0
	-- Switch workspaces with mainMod + [0-9]
	hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ workspace = i }))
	-- Move active window to a workspace with mainMod + SHIFT + [0-9]
	hl.bind(mainMod .. " + " .. shiftMod .. " + " .. key, hl.dsp.window.move({ workspace = i }))
end

-- Move active window to another workspace
hl.bind(mainMod .. " + " .. shiftMod .. " + " .. "left", hl.dsp.window.move({ workspace = "e-1" }))
hl.bind(mainMod .. " + " .. shiftMod .. " + " .. "right", hl.dsp.window.move({ workspace = "e+1" }))

-- Move active workspace to monitor
hl.bind(mainMod .. " + " .. altMod .. " + " .. shiftMod .. " + " .. "left", hl.dsp.workspace.move({ monitor = "-1" }))
hl.bind(mainMod .. " + " .. altMod .. " + " .. shiftMod .. " + " .. "right", hl.dsp.workspace.move({ monitor = "+1" }))

-- Example special workspace (scratchpad)
hl.bind(mainMod .. " + " .. "S", hl.dsp.workspace.toggle_special("magic"))
hl.bind(mainMod .. " + " .. shiftMod .. " + " .. "S", hl.dsp.window.move({ workspace = "special:magic" }))

-- Scroll through existing workspaces with mainMod + scroll
hl.bind(mainMod .. " + " .. "mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + " .. "mouse_up", hl.dsp.focus({ workspace = "e-1" }))

-- Move/resize windows with mainMod + LMB/RMB and dragging
hl.bind(mainMod .. " + " .. "mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mainMod .. " + " .. "mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Hyprshot Screenshots
hl.bind("PRINT", hl.dsp.exec_cmd("hyprshot -m region"))
hl.bind(mainMod .. " + " .. shiftMod .. " + " .. "PRINT", hl.dsp.exec_cmd("hyprshot -m window"))
