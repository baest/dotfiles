-- Example hyprdynamic config
-- Put this in e.g. ~/.config/hypr/conf/hyprdynamic.lua and require("conf.hyprdynamic")
-- from hyprland.lua (instead of conf.dynamicmonitor).

local dm = require("hyprdynamic")

dm.config({
	-- Alias -> how to recognise the monitor. `desc` is a plain substring match on
	-- the monitor description; `name = "eDP-1"` or `match = function(mon) ... end`
	-- also work. A bare string is shorthand for { desc = "..." }.
	monitors = {
		laptop = { name = "eDP-1" },
		home = { desc = "ViewSonic Corporation VP2458 VKR213640536" },
		work_left = { desc = "Dell Inc. DELL U2721DE 9Y4T023" },
		work_right = { desc = "Dell Inc. DELL U2722DE F8BYX13" },
	},

	-- Workspace to focus when Hyprland starts. A setup (or `default`) can
	-- override it with its own `start_workspace`.
	start_workspace = 1,

	-- Window rules active in every setup (any hl.window_rule field works).
	-- A setup can override one by using the same `name`, or drop it with
	-- { name = "...", enabled = false }. `monitor = "<alias>"` is resolved to the
	-- real output, and the rule is skipped if that monitor isn't connected.
	window_rules = {
		{ name = "match_class_org_qute", match = { class = "org.qutebrowser.qutebrowser" }, workspace = 8 },
		{ name = "match_class_firefox", match = { class = "firefox" }, workspace = 7 },
		{ name = "match_class_vivaldi", match = { class = "(vivaldi-.*)" }, workspace = 9 },
		{ name = "match_class_slack", match = { class = "slack" }, workspace = 10 },
		{ match = { class = "dev.noctalia.Noctalia" }, float = true, size = { 1080, 920 } },
	},

	-- First setup whose conditions all hold wins. Conditions:
	--   requires     = { ... }  all must be connected
	--   requires_any = { ... }  at least one must be connected
	--   excludes     = { ... }  none may be connected
	--   when         = function(ctx) return bool end   (ctx.connected[alias], ctx.monitors)
	setups = {
		{
			name = "home",
			requires = { "home" },
			outputs = {
				laptop = { mode = "preferred", position = "0x0", scale = "auto" },
				home = { mode = "preferred", position = "auto-left", scale = 1 },
			},
			workspaces = {
				home = { "1-9" },
				laptop = { 10 },
			},
			window_rules = {},
		},
		{
			name = "work",
			requires = { "work_left", "work_right" },
			outputs = {
				laptop = { mode = "3840x2400@60", position = "0x0", scale = "auto" },
				work_left = { mode = "preferred", position = "auto-right", scale = 1 },
				work_right = { mode = "preferred", position = "auto-right", scale = 1 },
			},
			workspaces = {
				dell_left = "1-6",
				dell_right = { "7-9" },
				laptop = { 10 },
			},
		},
	},

	-- Used when no setup matches.
	default = {
		outputs = {
			laptop = { mode = "preferred", position = "auto", scale = "auto" },
		},
		workspaces = { laptop = "1-10" },
		window_rules = {},
		-- Monitors no setup configures (e.g. a projector) get this.
		unknown = { mode = "preferred", position = "auto", scale = "auto" },
	},

	options = {
		notify = false,
		-- events = { "monitor.added", "monitor.removed", "config.reloaded", "hyprland.start" },
		-- move_existing = true,
		-- default_rule = true,
		-- debounce_ms = 300,
		-- notify = true,
		-- log = false,
		-- log_file = "~/.cache/hyprdynamic.log", -- also log to a file that survives reboots
		-- log_file_max_kb = 1024, -- rotate to <log_file>.1 past this size
		-- move_windows = true, -- on setup change, move open windows to their rule's workspace/monitor
		-- match_mode = "full", -- "full" or "partial" regex matching when moving windows
		-- settle_ms = 100, -- wait after moving workspaces before fixing what each monitor shows
		-- focus_settle_ms = 500, -- focus change counts only if no hotplug follows within this time
		-- guard_max_events = 8, -- pause after this many hotplug events within guard_window_ms (0 = off)
		-- guard_window_ms = 30000,
		-- on_change = function(old, new, ctx) hl.exec_cmd("pkill -SIGUSR2 waybar") end,
	},
})

-- hl.monitor({
-- 	output = "eDP-1",
-- 	mode = "preferred",
-- 	position = "0x0",
-- 	scale = "auto",
-- })
--
-- -- work monitor
-- hl.monitor({
-- 	output = "desc:Dell Inc. DELL U2721DE 9Y4T023",
-- 	mode = "preferred",
-- 	position = "auto-right",
-- 	scale = 1.0,
-- })
--
-- -- work monitor
-- hl.monitor({
-- 	output = "desc:Dell Inc. DELL U2719DC F8BYX13",
-- 	mode = "preferred",
-- 	position = "auto-right",
-- 	scale = 1.0,
-- })
--
-- -- home monitor
-- hl.monitor({
-- 	output = "desc:ViewSonic Corporation VP2458 VKR213640536",
-- 	mode = "preferred",
-- 	position = "auto-left",
-- 	scale = 1,
-- })
