--#################
--### AUTOSTART ###
--#################

--Autostart necessary processes (like notifications daemons, status bars, etc.)
--Or execute your favorite apps at launch like this:

--exec-once = $terminal
--exec-once = nm-applet &
--exec-once = waybar & hyprpaper & firefox
hl.on("hyprland.start", function()
	hl.exec_cmd("hyprpaper")
	hl.exec_cmd("mako")
	hl.exec_cmd("qs")
end)
