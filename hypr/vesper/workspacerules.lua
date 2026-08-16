local programs = require("vesper/programs")

-- Smart gaps
-- hl.workspace_rule({ workspace = "s[false] w[tv1]", gaps_out = 0, gaps_in = 0 })
-- hl.workspace_rule({ workspace = "s[false] f[1]", gaps_out = 0, gaps_in = 0 })
-- hl.window_rule({ match = { float = false, workspace = "s[false] w[tv1]" }, border_size = 0 })
-- hl.window_rule({ match = { float = false, workspace = "s[false] w[tv1]" }, rounding = 0 })
-- hl.window_rule({ match = { float = false, workspace = "s[false] f[1]" }, border_size = 0 })
-- hl.window_rule({ match = { float = false, workspace = "s[false] f[1]" }, rounding = 0 })

-- hl.workspace_rule({
-- 	workspace = "r[1-10] w[t]",
-- 	-- monitor = "eDP-1",
--   no_rounding = true,
-- })

-- hl.workspace_rule({
-- 	workspace = "r[11-20]",
-- 	monitor = "HDMI-A-1",
-- })

hl.workspace_rule({
	workspace = "special:terminal",
	layout = "scrolling",
	on_created_empty = programs.terminal,
	gaps_out = 64,
	gaps_in = 16,
  border_size = 0,

})

hl.workspace_rule({
	workspace = "special:scratchpad",
	layout = "scrolling",
	on_created_empty = programs.musicPlayer,
	gaps_out = 64,
	gaps_in = 16,
  border_size = 0,
})
