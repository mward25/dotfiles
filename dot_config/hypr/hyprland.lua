-- This is a Hyprland Lua config file.
-- Refer to the wiki for more information.
-- https://wiki.hypr.land/Configuring/Start/

-- Please note not all available settings / options are set here.
-- For a full list, see the wiki

-- Load Catppuccin Macchiato color palette
local colors = require("catppuccin.macchiato")

------------------
---- MONITORS ----
------------------

-- -- See https://wiki.hypr.land/Configuring/Basics/Monitors/


hl.monitor({
	output = "DP-1",
	mode = "preferred",
	position = "0x0",
	scale = 1,
})

hl.monitor({
	output = "HDMI-A-1",
	mode = "preferred",
	position = "auto-down",
	scale = 1,
})

hl.monitor({
	output = "DP-2",
	mode = "highres",
	position = "auto-left",
})

hl.monitor({
	output = "vnctest",
	mode = "1872x1404",
	position = "auto-down",
	scale = 1,
})

hl.device({
	name="weida-hi-tech-cooltouch®-system-stylus",
	output="HDMI-A-1"
})

hl.device({
	name="weida-hi-tech-cooltouch®-system",
	output="HDMI-A-1"
})

-- Persistent workspaces
-- Default workspace config
hl.workspace_rule({ workspace = 1, monitor = "DP-1", persistent = true, layout = "dwindle", layout_opts = {  focus_follow = 0 } })
hl.workspace_rule({ workspace = 2, monitor = "DP-1", persistent = true, layout = "dwindle", layout_opts = {  focus_follow = 0 } })
hl.workspace_rule({
	workspace = 3,
	monitor = "DP-1",
	persistent = true,
	layout = "scrolling",
	layout_opts = {  focus_follow = 0 },
})
hl.workspace_rule({ workspace = 4, monitor = "DP-1", persistent = true, layout_opts = {  focus_follow = 0 } })
hl.workspace_rule({ workspace = 5, monitor = "DP-1", persistent = true, layout_opts = {  focus_follow = 0 } })

hl.workspace_rule({
	workspace = 6,
	monitor = "HDMI-A-1",
	persistent = true,
	layout = "scrolling",
	layout_opts = {  focus_follow = 0 },
})
hl.workspace_rule({ workspace = 7, monitor = "HDMI-A-1", persistent = true, layout_opts = {  focus_follow = 0 } })
hl.workspace_rule({ workspace = 8, monitor = "HDMI-A-1", persistent = true, layout_opts = {  focus_follow = 0 } })
hl.workspace_rule({ workspace = 9, monitor = "HDMI-A-1", persistent = true, layout_opts = {  focus_follow = 0 } })

---------------------
---- MY PROGRAMS ----
---------------------

-- Set programs that you use
local terminal = "kitty"
local fileManager = "pcmanfm-qt"
local menu = "rofi -show drun"

-------------------
---- AUTOSTART ----
-------------------

-- See https://wiki.hypr.land/Configuring/Basics/Autostart/

-- Autostart necessary processes (like notifications daemons, status bars, etc.)
hl.on("hyprland.start", function()
	--hl.exec_cmd('sleep 3 && restart-hypr-portal')
	--hl.exec_cmd('dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP=Hyprland')
	-- hl.exec_cmd('dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP XDG_SESSION_TYPE')
	-- hl.exec_cmd('sleep 2 && dbus-update-activation-environment --systemd --all && systemctl --user import-environment QT_QPA_PLATFORMTHEME')
	 -- hl.exec_cmd('systemctl --user import-environment WAYLAND_DISPLAY XDG_CURRENT_DESKTOP && dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP=hyprland')
	-- Maybe try this too :D dbus-update-activation-environment --systemd --all &&  systemctl --user import-environment QT_QPA_PLATFORMTHEME
	hl.exec_cmd("swaync")
	hl.exec_cmd("systemctl --user start hyprpolkitagent")
	hl.exec_cmd("awww-daemon")
	-- Sleeping is required, we want to make sure awww-daemon is launched first. 
	hl.exec_cmd("sleep 5 && wallpaper_helper.sh")
	hl.exec_cmd("waybar")
	hl.exec_cmd("sleep 5 && 1password --silent")
	hl.exec_cmd("copyq --start-server")
	hl.exec_cmd("blueman-applet")
	hl.exec_cmd("nm-applet")
	hl.exec_cmd("hypridle")
	hl.exec_cmd("sleep 5 && syncthingtray --wait")
	hl.exec_cmd("super-productivity")
	hl.exec_cmd("sleep 10 && workrave")
	--hl.exec_cmd("git annex assistant --autostart")
end)

-------------------------------
---- ENVIRONMENT VARIABLES ----
-------------------------------

-- See https://wiki.hypr.land/Configuring/Advanced-and-Cool/Environment-variables/

hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")

-- Recommended NVidia options
hl.env("LIBVA_DRIVER_NAME", "nvidia")
hl.env("__GLX_VENDOR_LIBRARY_NAME", "nvidia")

-- QT Config
hl.env("QT_QPA_PLATFORM", "wayland;xcb")
hl.env("QT_QPA_PLATFORMTHEME", "hyprqt6engine")

-- SDL Config
hl.env("SDL_VIDEODRIVER", "wayland,x11")

-- GTK Config
hl.env("GDK_BACKEND", "wayland,x11,*")

-- Try to mostly have things run in wayland native
hl.env("ELECTRON_OZONE_PLATFORM_HINT", "auto")

-- Hardware acceleration on nvidia
hl.env("NVD_BACKEND", "direct")

-- Clutter config
hl.env("CLUTTER_BACKEND", "wayland")

-----------------------
---- LOOK AND FEEL ----
-----------------------

-- Refer to https://wiki.hypr.land/Configuring/Basics/Variables/
hl.config({
	general = {
		gaps_in = 15,
		gaps_out = 30,

		border_size = 2,

		col = {
			active_border = { colors = { colors.blue.hex, colors.green.hex }, angle = 45 },
			inactive_border = colors.overlay0.hex,
		},

		-- Set to true to enable resizing windows by clicking and dragging on borders and gaps
		resize_on_border = false,

		-- Please see https://wiki.hypr.land/Configuring/Advanced-and-Cool/Tearing/ before you turn this on
		allow_tearing = false,

		layout = "dwindle",
	},

	decoration = {
		rounding = 10,
		rounding_power = 2,

		-- Change transparency of focused and unfocused windows
		active_opacity = 1.0,
		inactive_opacity = 1.0,

		shadow = {
			enabled = true,
			range = 4,
			render_power = 3,
			color = colors.crust.hex,
		},

		blur = {
			enabled = true,
			size = 3,
			passes = 1,
			vibrancy = 0.1696,
		},
		wobble = {
			enabled = true,
			mass = 0.5
		},
		motion_blur = {
			enabled = true,
			samples = 64
		}
	},

	animations = {
		enabled = true,
	},
	xwayland = {
		force_zero_scaling = true
	}
})

-- Custom curves and animations, see https://wiki.hypr.land/Configuring/Advanced-and-Cool/Animations/
hl.curve("easeOutQuint", { type = "bezier", points = { { 0.23, 1 }, { 0.32, 1 } } })
hl.curve("easeInOutCubic", { type = "bezier", points = { { 0.65, 0.05 }, { 0.36, 1 } } })
hl.curve("linear", { type = "bezier", points = { { 0, 0 }, { 1, 1 } } })
hl.curve("almostLinear", { type = "bezier", points = { { 0.5, 0.5 }, { 0.75, 1 } } })
hl.curve("quick", { type = "bezier", points = { { 0.15, 0 }, { 0.1, 1 } } })

hl.animation({ leaf = "global", enabled = true, speed = 10, bezier = "default" })
hl.animation({ leaf = "border", enabled = true, speed = 5.39, bezier = "easeOutQuint" })
hl.animation({ leaf = "windows", enabled = true, speed = 4.79, bezier = "easeOutQuint" })
hl.animation({ leaf = "windowsIn", enabled = true, speed = 4.1, bezier = "easeOutQuint", style = "popin 87%" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 1.49, bezier = "linear", style = "popin 87%" })
hl.animation({ leaf = "fadeIn", enabled = true, speed = 1.73, bezier = "almostLinear" })
hl.animation({ leaf = "fadeOut", enabled = true, speed = 1.46, bezier = "almostLinear" })
hl.animation({ leaf = "fade", enabled = true, speed = 3.03, bezier = "quick" })
hl.animation({ leaf = "layers", enabled = true, speed = 3.81, bezier = "easeOutQuint" })
hl.animation({ leaf = "layersIn", enabled = true, speed = 4, bezier = "easeOutQuint", style = "fade" })
hl.animation({ leaf = "layersOut", enabled = true, speed = 1.5, bezier = "linear", style = "fade" })
hl.animation({ leaf = "fadeLayersIn", enabled = true, speed = 1.79, bezier = "almostLinear" })
hl.animation({ leaf = "fadeLayersOut", enabled = true, speed = 1.39, bezier = "almostLinear" })
hl.animation({ leaf = "workspaces", enabled = true, speed = 1.94, bezier = "almostLinear", style = "fade" })
hl.animation({ leaf = "workspacesIn", enabled = true, speed = 1.21, bezier = "almostLinear", style = "fade" })
hl.animation({ leaf = "workspacesOut", enabled = true, speed = 1.94, bezier = "almostLinear", style = "fade" })

-- See https://wiki.hypr.land/Configuring/Layouts/Dwindle-Layout/ for more
hl.config({
	dwindle = {
		preserve_split = true, -- You probably want this
	},
})

-- See https://wiki.hypr.land/Configuring/Layouts/Master-Layout/ for more
hl.config({
	master = {
		new_status = "master",
	},
})

----------------
----  MISC  ----
----------------

hl.config({
	misc = {
		force_default_wallpaper = 0, -- Set to 0 or 1 to disable the anime mascot wallpapers (-1 for anime wallpaper)
		disable_hyprland_logo = true, -- If true disables the random hyprland logo / anime girl background. :(
		animate_manual_resizes = false,
	},
})

---------------
---- INPUT ----
---------------

hl.config({
	input = {
		kb_layout = "us",
		kb_variant = "",
		kb_model = "",
		kb_options = "",
		kb_rules = "",

		follow_mouse = 1,

		sensitivity = 0, -- -1.0 - 1.0, 0 means no modification.

		touchpad = {
			natural_scroll = false,
		},
	},
})

-- Example per-device config
-- See https://wiki.hypr.land/Configuring/Advanced-and-Cool/Devices/ for more
hl.device({
	name = "epic-mouse-v1",
	sensitivity = -0.5,
})

--------------------------
---- MIGRATED FUNCTIONS ----
--------------------------

-- Zoom factor management (replaces hypr_zoom.sh)
local zoom_factor = 1.0
local zoom_step = 0.1
local zoom_min = 1.0
local zoom_max = 5.0

local function adjust_zoom(direction)
	if direction == "in" then
		zoom_factor = math.min(zoom_factor + zoom_step, zoom_max)
	elseif direction == "out" then
		zoom_factor = math.max(zoom_factor - zoom_step, zoom_min)
	end
	hl.dispatch(hl.dsp.cursor({zoom_factor = zoom_factor}))
end

-- Window resize with animation (replaces hypr_resize.sh)
local function resize_window(x_delta, y_delta)
	hl.dispatch(hl.dsp.exec_cmd("hyprctl keyword misc:animate_manual_resizes true"))
	hl.dispatch(hl.dsp.window.resize({ x = x_delta, y = y_delta, relative = true }))
	hl.dispatch(hl.dsp.exec_cmd("hyprctl keyword misc:animate_manual_resizes false"))
end

-- Special workspace toggle (replaces toggle_special.sh)
local function toggle_special_workspace()
	local active_window = hl.get_active_window()
	if active_window and active_window.workspace then
		if active_window.workspace.name:match("^special:") then
			hl.dispatch(hl.dsp.window.move({ workspace = "previous" }))
		else
			hl.dispatch(hl.dsp.window.move({ workspace = "special:magic" }))
		end
	end
end

-- Dispatch a different action depending on the active workspace's tiled layout
local function layout_bind(bind_table)
	return function()
		local workspace = hl.get_active_special_workspace() or hl.get_active_workspace()
		if not workspace then
			return
		end
		local layout = workspace.tiled_layout
		if bind_table[layout] then
			hl.dispatch(bind_table[layout])
		end
	end
end

-- Cycle the active workspace through a list of tiling layouts.
local layouts = { "dwindle", "scrolling", "monocle" }

local function cycle_layout(direction)
	local special = hl.get_active_special_workspace()
	local workspace = special or hl.get_active_workspace()
	if not workspace then
		return
	end

	local current = workspace.tiled_layout

	local idx = 1
	for i, layout in ipairs(layouts) do
		if layout == current then
			idx = i
			break
		end
	end

	local next_idx
	if direction == "prev" then
		next_idx = idx - 1
		if next_idx < 1 then
			next_idx = #layouts
		end
	else
		next_idx = idx + 1
		if next_idx > #layouts then
			next_idx = 1
		end
	end

	hl.workspace_rule({
		workspace = tostring(special and workspace.name or workspace.id),
		layout = layouts[next_idx],
		layout_opts = {  focus_follow = 0 },
	})

	hl.dsp.exec_cmd("pkill -RTMIN+8 waybar")
end

---------------------
---- KEYBINDINGS ----
---------------------

local mainMod = "SUPER" -- Sets "Windows" key as main modifier

-- Example binds, see https://wiki.hypr.land/Configuring/Basics/Binds/ for more
hl.bind(mainMod .. " + return", hl.dsp.exec_cmd(terminal .. " -1"))
hl.bind(mainMod .. " + SHIFT + C", hl.dsp.window.close())
hl.bind(mainMod .. " + CTRL + M", hl.dsp.exit())
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(fileManager))
hl.bind(mainMod .. " + V", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + D", hl.dsp.exec_cmd(menu))
hl.bind(mainMod .. " + SHIFT + D", hl.dsp.exec_cmd("rofi -show run -run-command 'kitty -e {cmd}'"))
hl.bind(mainMod .. " + P", hl.dsp.window.pseudo())
hl.bind(
	mainMod .. " + X",
	layout_bind({
		dwindle = hl.dsp.layout("togglesplit"),
		scrolling = hl.dsp.layout("consume_or_expel prev"),
	})
)
hl.bind(
	mainMod .. " + SHIFT + X",
	layout_bind({
		dwindle = hl.dsp.layout("togglesplit"),
		scrolling = hl.dsp.layout("consume_or_expel next"),
	})
)
hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen())
hl.bind(mainMod .. " + R", hl.dsp.exec_cmd("~/.config/rofi/bin/general"))
hl.bind(mainMod .. " + W", hl.dsp.exec_cmd("~/.config/rofi/bin/web"))
hl.bind(mainMod .. " + SHIFT + R", hl.dsp.exec_cmd("toggle_numen.sh"))
hl.bind(mainMod .. " + period", hl.dsp.layout("consume_or_expel prev"))
hl.bind(mainMod .. " + comma", hl.dsp.layout("consume_or_expel next"))

-- Cycle the active workspace's tiling layout
hl.bind(mainMod .. " + bracketright", function()
	cycle_layout("next")
end)
hl.bind(mainMod .. " + bracketleft", function()
	cycle_layout("prev")
end)

-- Set active column width: 100% (scrolling layout)
hl.bind(
	mainMod .. " + m",
	layout_bind({
		scrolling = hl.dsp.layout("colresize 1.0"),
	})
)
-- Set active column width: 50% (scrolling layout)
hl.bind(
	mainMod .. " + SHIFT + M",
	layout_bind({
		scrolling = hl.dsp.layout("colresize 0.5"),
	})
)

-- Zoom in/out (DPI scaling via cursor zoom factor)
hl.bind(mainMod .. " + SHIFT + minus", function()
	adjust_zoom("in")
end)
hl.bind(mainMod .. " + minus", function()
	adjust_zoom("out")
end)

-- Screenshot
hl.bind("Print", hl.dsp.exec_cmd("hyprshot -z -m region --clipboard-only"))

-- Move focus with mainMod + vim keys
hl.bind(mainMod .. " + H", hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + K", hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + J", hl.dsp.focus({ direction = "down" }))
hl.bind(mainMod .. " + L", hl.dsp.focus({ direction = "right" }))

-- Focus monitor (switch monitor) with super+ctrl+shift + vim keys
hl.bind(mainMod .. " + CTRL + SHIFT + H", hl.dsp.focus({ monitor = "l" }))
hl.bind(mainMod .. " + CTRL + SHIFT + K", hl.dsp.focus({ monitor = "u" }))
hl.bind(mainMod .. " + CTRL + SHIFT + J", hl.dsp.focus({ monitor = "d" }))
hl.bind(mainMod .. " + CTRL + SHIFT + L", hl.dsp.focus({ monitor = "r" }))

-- Swap window with another
hl.bind(mainMod .. " + SHIFT + H", hl.dsp.window.swap({ direction = "left" }))
hl.bind(mainMod .. " + SHIFT + K", hl.dsp.window.swap({ direction = "up" }))
hl.bind(mainMod .. " + SHIFT + J", hl.dsp.window.swap({ direction = "down" }))
hl.bind(mainMod .. " + SHIFT + L", hl.dsp.window.swap({ direction = "right" }))

-- Resize window
local resize_vel = 20
hl.bind(mainMod .. " + CTRL + H", function()
	resize_window(-resize_vel, 0)
end, { repeating = true })
hl.bind(mainMod .. " + CTRL + K", function()
	resize_window(0, resize_vel)
end, { repeating = true })
hl.bind(mainMod .. " + CTRL + J", function()
	resize_window(0, -resize_vel)
end, { repeating = true })
hl.bind(mainMod .. " + CTRL + L", function()
	resize_window(resize_vel, 0)
end, { repeating = true })

-- Switch workspaces with mainMod + [0-9]
-- Move active window to a workspace with mainMod + SHIFT + [0-9]
for i = 1, 10 do
	local key = i % 10 -- 10 maps to key 0
	hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ workspace = i }))
	hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i, follow = false }))
end

-- Focus urgent window
hl.bind(mainMod .. " + u", hl.dsp.focus({ urgent_or_last = true }))

-- Example special workspace (scratchpad)
hl.bind(mainMod .. " + S", hl.dsp.workspace.toggle_special("magic"))
hl.bind(mainMod .. " + SHIFT + S", toggle_special_workspace)

-- Scroll through existing workspaces with mainMod + scroll
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }))

-- Move/resize windows with mainMod + LMB/RMB and dragging
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Laptop multimedia keys for volume and LCD brightness
hl.bind(
	"XF86AudioRaiseVolume",
	hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"),
	{ locked = true, repeating = true }
)
hl.bind(
	"XF86AudioLowerVolume",
	hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),
	{ locked = true, repeating = true }
)
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"), { locked = true })
hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"), { locked = true })
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl s 10%+"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl s 10%-"), { locked = true, repeating = true })

-- Requires playerctl
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true })

hl.bind(mainMod .. " + t", hl.dsp.exec_cmd("swaync-client -t"))

-- Super Productivity global shortcuts (work even when its window isn't focused)
hl.bind("SUPER + A", hl.dsp.global("superproductivity:17C340A4C3FE006F23F072A2F5EFA350-Command+A"))
hl.bind("SUPER + N", hl.dsp.global("superproductivity:95490853E510B6A48FDEBAB9C4A576F0-Command+N"))

--------------------------------
---- WINDOWS AND WORKSPACES ----
--------------------------------

-- See https://wiki.hypr.land/Configuring/Basics/Window-Rules/
-- and https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/

-- Ignore maximize requests from apps. You'll probably like this.
hl.window_rule({
	name = "suppressevent maximize",
	match = { class = ".*" },
	suppress_event = "maximize",
})

hl.window_rule({
	name = "nofocus",
	match = {
		class = "^$",
		title = "^$",
		xwayland = true,
		float = true,
		fullscreen = false,
		pin = false,
	},
	no_initial_focus = true,
})

-- Put super-productivity on workspace 6
hl.window_rule({
	match = {
		class = "^superproductivity$",
	},
	workspace = 6,
})
hl.window_rule({
	match = {
		initial_title = "^Super Productivity Task Widget$",
	},
	float = true,
})

-- Put my testing window on workspace 8
hl.window_rule({
	match = {
		title = "^tst_.*",
	},
	workspace = 8,
	no_initial_focus = true,
	--focus=false,
	float = true,
})
hl.window_rule({
	match = {
		title = "^Spotify$",
	},
	workspace = "special:magic",
	--no_initial_focus = true,
})
hl.window_rule({
	match = {
		title = "^Workrave$",
	},
	float = true,
	monitor = "DP-1",
	move = {2445,1347},
	pin = true,
	opacity = "0.8",
	-- border_size = 0,
	-- xray = true,
	no_blur = true,
	-- opaque = true
})
-- hl.curve( "workspace_bezier", { type = "bezier", points = { {0.42, 0}, {0.58, 1} } })
-- hl.animation({ leaf = "workspaces", enabled = true, speed = 8, bezier = "workspace_bezier" })
-- hl.curve( "rubber", { type = "spring", mass = 1, stiffness = 10, damping = 10 } )
-- hl.animation({ leaf = "workspaces", enabled = true, speed = 8, curve = "default", style = "slidefade 20%", spring = "rubber"})
