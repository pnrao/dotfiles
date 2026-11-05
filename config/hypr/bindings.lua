-- Keep only your personal keybinding overrides here. Add new bindings or
-- unbind defaults before replacing them.

-- See current bindings and descriptions:
--   omarchy menu keybindings --print

-- To disable every Omarchy default binding, set this in
-- ~/.config/hypr/hyprland.lua before require("default.hypr.omarchy"), then add
-- only the bindings you want below:
--   omarchy_default_bindings = false

-- To disable all preinstalled app/webapp bindings, set:
--   omarchy_preinstalled_bindings = false

-- Add a new binding.
-- o.bind("SUPER + SHIFT + R", "SSH", "alacritty -e ssh your-server")

-- Change an existing binding by unbinding it first, then binding the key again.
-- This example changes SUPER+SPACE from the launcher to the Omarchy root menu.
-- hl.unbind("SUPER + SPACE")
-- o.bind("SUPER + SPACE", "Omarchy menu", "omarchy-menu toggle root")

-- Disable a default binding without replacing it.
-- hl.unbind("SUPER + SHIFT + B")

-- Logitech MX Keys examples:
-- o.bind("SUPER + SHIFT + S", nil, "omarchy-capture-screenshot")
-- o.bind("SUPER + H", nil, "voxtype record toggle")
-- o.bind("SUPER + PERIOD", nil, "omarchy-shell shell toggle omarchy.emojis")

-- Close windows with Alt+F4 only: every default close binding is removed.
hl.unbind("SUPER + W")
hl.unbind("SUPER + Q")
hl.unbind("CTRL + ALT + DELETE")
o.bind("ALT + F4", "Close window", hl.dsp.window.close())

-- Disable universal select-all.
hl.unbind("SUPER + A")

-- Disable the Quake console and its move-window binding.
hl.unbind("SUPER + grave")
hl.unbind("SUPER + SHIFT + grave")

-- SUPER+C launches WezTerm in the active terminal's cwd (replaces Universal
-- copy). Ghostty stays the default terminal, so SUPER+RETURN and the screensaver,
-- which doesn't support WezTerm, use Ghostty.
o.rebind("SUPER + C", "WezTerm", { launch = 'wezterm start --cwd "$(omarchy-cmd-terminal-cwd)"' })

-- Disable universal paste.
hl.unbind("SUPER + V")

-- Ctrl+Shift+Esc launches qps (task manager).
o.bind("CTRL + SHIFT + ESCAPE", "Task manager", "qps")

-- SUPER+X maximizes (fullscreen keeping the bar) instead of universal cut.
o.rebind("SUPER + X", "Maximize", hl.dsp.window.fullscreen({ mode = "maximized" }))

-- SUPER+E opens the default file manager (the inode/directory handler), so it
-- follows Omarchy if it ever changes from nautilus.
o.bind("SUPER + E", "File manager", { launch = "xdg-open " .. os.getenv("HOME") })

-- SUPER+SHIFT+B restarts the Omarchy shell (bar) instead of opening the browser.
o.rebind("SUPER + SHIFT + B", "Reload bar", "omarchy restart shell")

-- SUPER+SHIFT+R reloads the Hyprland config.
o.bind("SUPER + SHIFT + R", "Reload Hyprland", "hyprctl reload")

-- ALT+F2 also opens the apps grid (as SUPER+ALT+SPACE does).
o.bind("ALT + F2", "Apps", "omarchy-menu toggle apps")

-- SUPER+S launches Sublime Text instead of toggling the scratchpad, and the
-- scratchpad's move-window binding is dropped too.
hl.unbind("SUPER + ALT + S")
o.rebind("SUPER + S", "Sublime Text", "subl")
