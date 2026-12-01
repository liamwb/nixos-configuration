hl.window_rule({
	match = {
		class = ".*",
	},
	suppress_event = "maximize",
})
hl.window_rule({
	match = {
		class = "(.blueman-manager-wrapped|org.pulseaudio.pavucontrol)",
	},
	float = true,
})
hl.window_rule({
	match = {
		class = "Rofi",
	},
	float = true,
})
hl.window_rule({
	match = {
		class = "OpenSSH Authentication Passphrase request",
	},
	float = true,
})
hl.window_rule({
	match = {
		class = "org.kde.kwalletmanager5",
	},
	float = true,
})
hl.window_rule({
	match = {
		class = "Matplotlib",
	},
	float = true,
})
hl.window_rule({
	match = {
		class = "^(xwaylandvideobridge)$",
	},
	opacity = "0.0 override",
})
