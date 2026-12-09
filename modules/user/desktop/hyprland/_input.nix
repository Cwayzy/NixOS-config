{
  content = ''
-- INPUT --
hl.config({
	input = {
		kb_layout = "ee",
		kb_variant = "",
		kb_model = "",
		kb_options = "",
		kb_rules = "",

		follow_mouse = 1,

		sensitivity = 0,

		touchpad = {
			natural_scroll = false,
			disable_while_typing = false,
		},
	},
})

hl.gesture({
	fingers = 3,
	direction = "horizontal",
	action = "workspace",
})

-- ENVIORMENT --
hl.env("HYPRCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_THEME", "Adwaita")

hl.config({ xwayland = { force_zero_scaling = true } })
hl.config({ cursor = { no_hardware_cursors = 1 } })
  '';
  autoLoad = true;
}
