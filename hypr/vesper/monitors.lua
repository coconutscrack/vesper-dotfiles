local eDPscale = 1.2
local HDMIscale = 1.0

hl.monitor({
	output = "",
	mode = "preferred",
	position = "auto",
	scale = 1,
})

hl.monitor({
	output = "eDP-1",
	mode = "1920x1080@144",
	position = "0x0",
	scale = eDPscale,
})

hl.monitor({
	output = "HDMI-A-1",
	mode = "1920x1080@165",
	-- position = "1920x0",
	position = 1920 / eDPscale .. "x0",
	scale = HDMIscale,
})
