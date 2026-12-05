hl.config({
	general = {
		-- See https://wiki.hyprland.org/Configuring/Variables/ for more
		gaps_in = 1,
		gaps_out = 2,
		border_size = 2,
		-- TODO:
		col = {
			active_border = { colors = { "rgba(33ccffee)", "rgba(00ff99ee)" }, angle = 45 },
			inactive_border = "rgba(595959aa)",
		},
		layout = "master",
		-- Please see https://wiki.hyprland.org/Configuring/Tearing/ before you turn this on
		allow_tearing = false,
	},
	input = {
		kb_layout = "us",
		--kb_layout = us,dk
		kb_variant = "",
		kb_model = "",
		kb_options = "compose:caps",
		-- kb_options = grp:win_space_toggle, compose:caps
		kb_rules = "",
		follow_mouse = 1,
		touchpad = {
			natural_scroll = true,
			scroll_factor = 0.4,
		},
		sensitivity = 0,
		-- -1.0 - 1.0, 0 means no modification.
	},
	decoration = {
		-- See https://wiki.hyprland.org/Configuring/Variables/ for more
		blur = {
			enabled = false,
			size = 3,
			passes = 1,
		},
		rounding = 5,
		shadow = {
			enabled = false,
		},
		--drop_shadow = yes
		--shadow_range = 4
		--shadow_render_power = 3
		--col.shadow = rgba(1a1a1aee)
	},
	animations = {
		enabled = true,
		-- Some default animations, see https://wiki.hyprland.org/Configuring/Animations/ for more
	},
	ecosystem = {
		no_update_news = true,
	},
	misc = {
		-- See https://wiki.hyprland.org/Configuring/Variables/ for more
		force_default_wallpaper = -1,
		-- Set to 0 to disable the anime mascot wallpapers
		key_press_enables_dpms = true,
		disable_hyprland_logo = true,
		disable_splash_rendering = true,
	},
})
