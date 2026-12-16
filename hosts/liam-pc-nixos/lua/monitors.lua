hl.monitor({
	output = "DP-3",
	mode = "1920x1080@60",
	position = "0x0",
	scale = "1",
})
-- TODO: hyprpaper in home.nix uses DP-2, not DP-1 — check which is correct
hl.monitor({
	output = "DP-1",
	mode = "1920x1080@165",
	position = "1920x0",
	scale = "1",
})

-- per-device mouse sensitivity (lives here because it's host specific)
-- UNTESTED: hl.device was taken from the Hyprland 0.57.2 lua stubs, check it works
hl.device({
	name = "tt-esports-iris-optical-rgb",
	sensitivity = -0.8,
})
