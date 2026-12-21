--#############################
--### ENVIRONMENT VARIABLES ###
--#############################

--# See https://wiki.hyprland.org/Configuring/Environment-variables/
--hl.env("Adwaita", "24")
hl.env("XCURSOR_THEME", "Bibata-Modern-Classic")
hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_THEME", "Bibata-Modern-Classic")
hl.env("HYPRCURSOR_SIZE", "24")

hl.on("hyprland.start", function()
	hl.exec_cmd("hyprctl setcursor Bibata-Modern-Classic 24")
end)
