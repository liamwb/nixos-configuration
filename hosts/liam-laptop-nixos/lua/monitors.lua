hl.monitor({
	output = "eDP-1",
	mode = "3840x2160@60",
	position = "0x0",
	scale = "2",
})
-- add other monitors to the right at default res
hl.monitor({
	output = "",
	mode = "preferred",
	position = "auto",
	scale = "1",
})

-- 2x scaling for the 4k panel
hl.env("QT_AUTO_SCREEN_SCALE_FACTOR", "2")
hl.env("GDK_SCALE", "2")
