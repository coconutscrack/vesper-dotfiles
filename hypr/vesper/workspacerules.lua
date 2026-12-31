local programs = require("vesper/programs")

-- Smart gaps
-- hl.workspace_rule({ workspace = "s[false] w[tv1]", gaps_out = 0, gaps_in = 0 })
-- hl.workspace_rule({ workspace = "s[false] f[1]", gaps_out = 0, gaps_in = 0 })
-- hl.window_rule({ match = { float = false, workspace = "s[false] w[tv1]" }, border_size = 0 })
-- hl.window_rule({ match = { float = false, workspace = "s[false] w[tv1]" }, rounding = 0 })
-- hl.window_rule({ match = { float = false, workspace = "s[false] f[1]" }, border_size = 0 })
-- hl.window_rule({ match = { float = false, workspace = "s[false] f[1]" }, rounding = 0 })

hl.workspace_rule({
	workspace = "1",
	monitor = "eDP-1",
	default = true,
})

for i = 2, 10 do
	hl.workspace_rule({
		workspace = tostring(i),
		monitor = "HDMI-A-1",
		default = i == 2,
	})
end

hl.workspace_rule({
	workspace = "special:terminal",
	layout = "scrolling",
	gaps_out = 24,
	gaps_in = 12,
	-- border_size = 0,
})

hl.workspace_rule({
	workspace = "special:scratchpad",
	layout = "scrolling",
	-- on_created_empty = programs.musicPlayer,
	gaps_out = 64,
	gaps_in = 12,
	-- border_size = 0,
})
