local programs = require("vesper/programs")

local mainMod = "SUPER" -- Sets "Windows" key as main modifier

-- Example binds, see https://wiki.hypr.land/Configuring/Basics/Binds/ for more
hl.bind(mainMod .. " + return", hl.dsp.exec_cmd(programs.terminal))
hl.bind(mainMod .. " + W", hl.dsp.window.close())

-- App binds
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(programs.browser))

-- Screenshot a region
hl.bind(mainMod .. " + SHIFT + 4", hl.dsp.exec_cmd("hyprshot -m region --clipboard-only"))

-- Configs script
hl.bind(mainMod .. " + C", hl.dsp.exec_cmd("./.config/hypr/scripts/configs.sh"))

-- Rofi drun
hl.bind(mainMod .. " + SPACE", hl.dsp.exec_cmd("rofi -show drun"))

-- Rofi bluetooth
hl.bind(mainMod .. " + B", hl.dsp.exec_cmd("rofi-bluetooth"))

-- Move workspace to eDP-1
hl.bind(mainMod .. " + CTRL + M", hl.dsp.workspace.move({ monitor = "+1" }))

-- closeWindowBind:set_enabled(false)
hl.bind(
	mainMod .. " + BACKSPACE",
	hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'")
)
hl.bind(mainMod .. " + N", hl.dsp.exec_cmd(programs.fileManager))
hl.bind(mainMod .. " + M", hl.dsp.exec_cmd(programs.musicPlayer))
hl.bind(mainMod .. " + V", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + O", hl.dsp.window.set_prop({ prop = "opaque", value = "toggle" }))
-- hl.bind(mainMod .. " + R", hl.dsp.exec_cmd(programs.menu))
hl.bind(mainMod .. " + P", hl.dsp.window.pseudo())
hl.bind(mainMod .. " + backslash", hl.dsp.layout("togglesplit")) -- dwindle only
hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen({ mode = "fullscreen", action = "toggle" }))

-- Reloads waybar/ags
-- hl.bind(mainMod .. " + R", hl.dsp.exec_cmd("pkill waybar ; waybar & disown"))
-- hl.bind(mainMod .. " + R", hl.dsp.exec_cmd("ags quit ; ags run & disown"))

-- Move focus with mainMod + vim keys
-- hl.bind(mainMod .. " + h", hl.dsp.focus({ direction = "left" }))
-- hl.bind(mainMod .. " + j", hl.dsp.focus({ direction = "down" }))
-- hl.bind(mainMod .. " + k", hl.dsp.focus({ direction = "up" }))
-- hl.bind(mainMod .. " + l", hl.dsp.focus({ direction = "right" }))

-- Move focus with mainMod + vim keys. Unsets fullscreen before doing so.
local directions = {
	h = "left",
	j = "down",
	k = "up",
	l = "right",
}
for key, dir in pairs(directions) do
	hl.bind(mainMod .. " + " .. key, function()
		local win = hl.get_active_window()
		if win and win.fullscreen_client > 0 then
			hl.dispatch(hl.dsp.window.fullscreen({ mode = "fullscreen", action = "unset" }))
			hl.timer(function()
				hl.dispatch(hl.dsp.focus({ direction = dir }))
				if win == hl.get_active_window() then
					hl.timer(function()
						hl.dispatch(hl.dsp.window.fullscreen({ mode = "fullscreen", action = "set" }))
					end, { timeout = 200, type = "oneshot" })
				end
			end, { timeout = 200, type = "oneshot" })
		else
			hl.dispatch(hl.dsp.focus({ direction = dir }))
		end
	end)
end

-- Move window with mainMod + vim keys
hl.bind(mainMod .. " + ALT + h", hl.dsp.window.move({ direction = "left" }))
hl.bind(mainMod .. " + ALT + j", hl.dsp.window.move({ direction = "down" }))
hl.bind(mainMod .. " + ALT + k", hl.dsp.window.move({ direction = "up" }))
hl.bind(mainMod .. " + ALT + l", hl.dsp.window.move({ direction = "right" }))

-- Focus next monitor in cycle
hl.bind("ALT + TAB", hl.dsp.focus({ monitor = "+1" }))

-- Resize window with mainMod + vim keys
hl.bind(
	mainMod .. " + CTRL + h",
	hl.dsp.window.resize({
		x = -30,
		y = 0,
		relative = true,
	}),
	{ repeating = true }
)
hl.bind(
	mainMod .. " + CTRL + j",
	hl.dsp.window.resize({
		x = 0,
		y = 30,
		relative = true,
	}),
	{ repeating = true }
)
hl.bind(
	mainMod .. " + CTRL + k",
	hl.dsp.window.resize({
		x = 0,
		y = -30,
		relative = true,
	}),
	{ repeating = true }
)
hl.bind(
	mainMod .. " + CTRL + l",
	hl.dsp.window.resize({
		x = 30,
		y = 0,
		relative = true,
	}),
	{ repeating = true }
)

-- Switch workspaces with mainMod + [0-9]
-- Move active window to a workspace with mainMod + SHIFT + [0-9]
for i = 1, 10 do
	local key = i % 10 -- 10 maps to key 0
	hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ workspace = i }))
	hl.bind(mainMod .. " + ALT + " .. key, hl.dsp.window.move({ workspace = i }))
end

for i = 1, 10 do
	local key = i % 10 -- 10 maps to key 0
	hl.bind(mainMod .. " + CTRL + " .. key, hl.dsp.focus({ workspace = i + 10 }))
	hl.bind(mainMod .. " + ALT + CTRL + " .. key, hl.dsp.window.move({ workspace = i + 10 }))
end

-- Example special workspace (scratchpad)
hl.bind(mainMod .. " + T", hl.dsp.workspace.toggle_special("terminal"))
hl.bind(mainMod .. " + ALT + T", hl.dsp.window.move({ workspace = "special:terminal" }))
hl.bind(mainMod .. " + S", hl.dsp.workspace.toggle_special("scratchpad"))
hl.bind(mainMod .. " + ALT + S", hl.dsp.window.move({ workspace = "special:scratchpad" }))

-- Scroll through existing workspaces with mainMod + scroll
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }))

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
hl.bind(
	"XF86AudioMute",
	hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),
	{ locked = true, repeating = true }
)
hl.bind(
	"XF86AudioMicMute",
	hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),
	{ locked = true, repeating = true }
)
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"), { locked = true, repeating = true })

-- Requires playerctl
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true })
