local eDPscale = 1.8
local HDMIscale = 1.0

hl.monitor({
	output = "",
	mode = "preferred",
	position = "auto",
	scale = 1,
})

hl.monitor({
	output = "eDP-1",
	mode = "2880x1800@120",
	position = "0x0",
	scale = eDPscale,
	vrr = 1,
	bitdepth = 10,
})

hl.monitor({
	output = "HDMI-A-1",
	mode = "1920x1080@165",
	-- position = "1920x0",
	position = 1920 / eDPscale .. "x0",
	scale = HDMIscale,
})
