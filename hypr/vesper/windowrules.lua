local programs = require("vesper/programs")

local suppressMaximizeRule = hl.window_rule({
	-- Ignore maximize requests from all apps. You'll probably like this.
	name = "suppress-maximize-events",
	match = { class = ".*" },

	suppress_event = "maximize",
})
-- suppressMaximizeRule:set_enabled(false)

hl.window_rule({
	-- Fix some dragging issues with XWayland
	name = "fix-xwayland-drags",
	match = {
		class = "^$",
		title = "^$",
		xwayland = true,
		float = true,
		fullscreen = false,
		pin = false,
	},

	no_focus = true,
})

hl.window_rule({
	name = "move-hyprland-run",
	match = { class = "hyprland-run" },

	move = "20 monitor_h-120",
	float = true,
})

-- Floating PiP windows
local pip_size = 0.3
local padding = 0.05
hl.window_rule({
	name = "float-pip-windows",
	match = { title = "^Picture-in-Picture$" },
	float = true,
	size = {
		"(monitor_w*" .. pip_size .. ")",
		"(monitor_h*" .. pip_size .. ")",
	},
	no_initial_focus = true,
	move = {
		"(monitor_w-(monitor_w*" .. pip_size .. ")-(monitor_w*" .. padding .. "))",
		"(monitor_h-(monitor_h*" .. pip_size .. ")-(monitor_w*" .. padding .. "))",
	},
	pin = true,
	border_size = 0,
	no_dim = true,
	no_blur = true,
	opaque = true,
})

hl.window_rule({
	name = programs.terminal,
	match = {
		class = programs.terminal,
	},
	workspace = "special:terminal",
	-- opaque = true,
	-- no_dim = true,
	xray = true,
})

hl.window_rule({
	name = "launch-spotify-in-special",
	match = {
		class = "spotify",
	},
	workspace = "special:scratchpad silent",
})

hl.window_rule({
	name = "launch-notion-in-special",
	match = {
		class = "cohesion",
	},
	workspace = "special:scratchpad silent",
})

hl.window_rule({
	name = "no-rounding-on-tiled",
	match = {
		float = false,
		workspace = "r[1-10]",
	},
	rounding = 0,
})

hl.on("window.open", function(w)
	local ws = w.workspace
	if ws == nil then
		return
	end

	local has_fullscreen = false
	for _, window in ipairs(hl.get_workspace_windows(ws)) do
		if window.fullscreen > 0 then
			has_fullscreen = true
		end
	end

	if has_fullscreen then
		local original_name = ws.name

		hl.dispatch(hl.dsp.window.move({
			workspace = "special:pending",
			follow = false,
			window = "address:" .. w.address,
		}))

		local windows = hl.get_workspace_windows(ws)
		for _, window in ipairs(windows) do
			if window.fullscreen > 0 then
				hl.dispatch(hl.dsp.window.fullscreen({ action = "unset", window = "address:" .. window.address }))
			end
		end

		hl.timer(function()
			hl.dispatch(hl.dsp.window.move({
				window = "address:" .. w.address,
				workspace = "name:" .. tostring(original_name),
			}))
		end, { timeout = 200, type = "oneshot" })
	end
end)

-- Layer rules also return a handle.
-- local overlayLayerRule = hl.layer_rule({
--     name  = "no-anim-overlay",
--     match = { namespace = "^my-overlay$" },
--     no_anim = true,
-- })
-- overlayLayerRule:set_enabled(false)

-- Hyprland-run windowrule
