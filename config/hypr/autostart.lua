-- Extra autostart processes.
-- o.launch_on_start("my-service")
o.launch_on_start("hypridle")
o.launch_on_start("systemd-cat -t idle-inhibit-bridge idle-inhibit-bridge")  -- see the dbus-inhibit rule in hyprland.lua
