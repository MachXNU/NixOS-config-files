local mod = "SUPER"


hl.env("XDG_SESSION_TYPE", "wayland")
hl.env("XCURSOR_THEME", "Bibata-Modern-Ice")
hl.env("XCURSOR_SIZE", "24")

package.path = package.path ..
    ";" .. os.getenv("HOME") .. "/.config/hypr/noctalia/?.lua"

-- require("noctalia-colors")

@hostImport@

hl.config({
    general = {
        allow_tearing = false,
        border_size = 2,
        gaps_in = 4,
        gaps_out = 8,
        layout = "dwindle",
        resize_on_border = false,
        snap = {
          enabled = true,
        },
    },
    decoration = {
        active_opacity = 1.000000,
        blur = {
            enabled = true,
            passes = 3,
            size = 6,
            vibrancy = 0.169600,
        },
        dim_inactive = true,
        dim_special = 0.070000,
        dim_strength = 0.025000,
        inactive_opacity = 0.850000,
        rounding = 12,
        rounding_power = 2,
        shadow = {
            color = "rgba(000000ff)",
            enabled = true,
            offset = "0 2",
            range = 30,
            render_power = 4,
        },
    },
    input = {
        float_switch_override_focus = false,
        follow_mouse = true,
        -- kb_layout = "us,us",
        -- kb_variant = ",colemak_dh",
        -- kb_options = "grp:caps_toggle",
        kb_layout = "us",
        resolve_binds_by_sym = true,
        left_handed = false,
        natural_scroll = true,
        numlock_by_default = true,
        repeat_delay = 300,
        repeat_rate = 50,
        sensitivity = 0,
        touchpad = {
            clickfinger_behavior = true,
            disable_while_typing = true,
            drag_lock = true,
            middle_button_emulation = true,
            natural_scroll = true,
            tap_to_click = false,
        },
    },
    misc = {
        disable_hyprland_logo = true,
        force_default_wallpaper = 0,
    },
    animations = {
        enabled = true;
    },
})

hl.layer_rule ({
    blur = true,
    blur_popups = true,
    ignore_alpha = 0.300000,
    match = { namespace = "noctalia-background-.*" },
    name = "noctalia",
})

hl.window_rule ({
    border_size = 0,
    center = true,
    dim_around = true,
    float = true,
    focus_on_activate = true,
    match = { class = "^(waypaper)$" },
    name = "waypaper-launcher",
    size = "1320 800",
    stay_focused = true,
})

hl.bind("SUPER + Q", function()
    hl.exec_cmd("kitty")
end)
-- hl.bind("SUPER + C", killactive())
hl.bind("SUPER + C", hl.dsp.window.close())
hl.bind("SUPER + M", function()
    hl.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch exit")
end)
hl.bind("SUPER + F", function()
    hl.exec_cmd("thunar")
end)
-- hl.bind("SUPER + V", hl.dsp.togglefloating())
hl.bind("SUPER + V", function ()
  local workspace = hl.get_active_workspace()
  if workspace == nil then
    return
  end

  local windows = hl.get_workspace_windows(workspace)
  for _, window in ipairs(windows) do
    hl.dispatch(hl.dsp.window.float({ window = window, action = "toggle" }))
  end
end)
hl.bind("SUPER + D", function()
    hl.exec_cmd("noctalia msg panel-toggle launcher")
end)
hl.bind("SUPER + L", function()
    hl.exec_cmd("hyprlock")
end)
hl.bind("SUPER + SHIFT + L", function()
    hl.exec_cmd("hyprlock & (loginctl lock-session && sleep 0.5 && systemctl suspend)")
end)
hl.bind("SUPER + W", function()
    -- hl.exec_cmd("$HOME/.local/bin/waypaper --config-file $HOME/.config/waypaper/config.ini")
    hl.exec_cmd("noctalia msg panel-toggle wallpaper")
end)
hl.bind("SUPER + R", function()
    hl.exec_cmd("pkill -USR1 gpu-screen-rec")
end)
hl.bind("SUPER + G", hl.dsp.window.fullscreen())
hl.bind("SUPER + left", hl.dsp.focus({ direction = "left" }))
hl.bind("SUPER + right", hl.dsp.focus({ direction = "right" }))
hl.bind("SUPER + up", hl.dsp.focus({ direction = "up" }))
hl.bind("SUPER + down", hl.dsp.focus({ direction = "down" }))
hl.bind("CTRL + ALT + Delete", function()
    hl.exec_cmd("hyprctl dispatch exit 0")
end)
hl.bind(" + XF86MonBrightnessDown", function()
    hl.exec_cmd("noctalia msg brightness-down")
end)
hl.bind(" + XF86MonBrightnessUp", function()
    hl.exec_cmd("noctalia msg brightness-up")
end)
hl.bind(" + XF86AudioRaiseVolume", function()
    hl.exec_cmd("noctalia msg volume-up")
end)
hl.bind(" + XF86AudioLowerVolume", function()
    hl.exec_cmd("noctalia msg volume-down")
end)
hl.bind(" + XF86AudioMute", function()
    hl.exec_cmd("noctalia msg volume-mute")
end)
hl.bind(" + XF86AudioPause", function()
    hl.exec_cmd("noctalia msg media pause")
end)
hl.bind(" + XF86AudioPlay", function()
    hl.exec_cmd("noctalia msg media play")
end)
hl.bind(" + XF86AudioNext", function()
    hl.exec_cmd("noctalia msg media next")
end)
hl.bind(" + XF86AudioPrev", function()
    hl.exec_cmd("noctalia msg media previous")
end)
hl.bind("SUPER + code:10", hl.dsp.focus({ workspace = "1" }))
hl.bind("SUPER + SHIFT + code:10", hl.dsp.window.move({ workspace = "1" }))
hl.bind("SUPER + code:11", hl.dsp.focus({ workspace = "2" }))
hl.bind("SUPER + SHIFT + code:11", hl.dsp.window.move({ workspace = "2" }))
hl.bind("SUPER + code:12", hl.dsp.focus({ workspace = "3" }))
hl.bind("SUPER + SHIFT + code:12", hl.dsp.window.move({ workspace = "3" }))
hl.bind("SUPER + code:13", hl.dsp.focus({ workspace = "4" }))
hl.bind("SUPER + SHIFT + code:13", hl.dsp.window.move({ workspace = "4" }))
hl.bind("SUPER + code:14", hl.dsp.focus({ workspace = "5" }))
hl.bind("SUPER + SHIFT + code:14", hl.dsp.window.move({ workspace = "5" }))
hl.bind("SUPER + code:15", hl.dsp.focus({ workspace = "6" }))
hl.bind("SUPER + SHIFT + code:15", hl.dsp.window.move({ workspace = "6" }))
hl.bind("SUPER + code:16", hl.dsp.focus({ workspace = "7" }))
hl.bind("SUPER + SHIFT + code:16", hl.dsp.window.move({ workspace = "7" }))
hl.bind("SUPER + code:17", hl.dsp.focus({ workspace = "8" }))
hl.bind("SUPER + SHIFT + code:17", hl.dsp.window.move({ workspace = "8" }))
hl.bind("SUPER + code:18", hl.dsp.focus({ workspace = "9" }))
hl.bind("SUPER + SHIFT + code:18", hl.dsp.window.move({ workspace = "9" }))
hl.bind("SUPER + mouse:272", hl.dsp.window.drag())
hl.bind("SUPER + mouse:273", hl.dsp.window.resize())

hl.on("hyprland.start", function()
    -- hl.exec_cmd("@dbusCmd@ --systemd DISPLAY HYPRLAND_INSTANCE_SIGNATURE WAYLAND_DISPLAY XDG_CURRENT_DESKTOP XDG_SESSION_TYPE GBM_BACKEND GBM_BACKENDS_PATH __GLX_VENDOR_LIBRARY_NAME WLR_NO_HARDWARE_CURSORS && systemctl --user stop hyprland-session.target && systemctl --user start hyprland-session.target")
    hl.exec_cmd("noctalia")
    hl.exec_cmd("dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP")
    -- hl.exec_cmd("@waypaper@ --restore --state-file $HOME/.config/waypaper/status")
end)

hl.curve("easeOutQuint", {
    type = "bezier",
    points = { {0.23, 1.0}, {0.32, 1.0} }
})
hl.curve("easeInOutCubic", {
    type = "bezier",
    points = { {0.65, 0.05}, {0.36, 1.0} }
})
hl.curve("linear", {
    type = "bezier",
    points = { {0.0, 0.0}, {1.0, 1.0} }
})
hl.curve("almostLinear", {
    type = "bezier",
    points = { {0.5, 0.5}, {0.75, 1.0} }
})
hl.curve("quick", {
    type = "bezier",
    points = { {0.15, 0.0}, {0.1, 1.0} }
})

hl.animation({
    leaf = "global",
    enabled = true,
    speed = 10.0,
    bezier = "default",
})
hl.animation({
    leaf = "border",
    enabled = true,
    speed = 5.39,
    bezier = "easeOutQuint",
})
hl.animation({
    leaf = "windows",
    enabled = true,
    speed = 4.79,
    bezier = "easeOutQuint",
})
hl.animation({
    leaf = "windowsIn",
    enabled = true,
    speed = 4.1,
    bezier = "easeOutQuint",
    style = "popin 87%",
})
hl.animation({
    leaf = "windowsOut",
    enabled = true,
    speed = 1.49,
    bezier = "linear",
    style = "popin 87%",
})
hl.animation({
    leaf = "fadeIn",
    enabled = true,
    speed = 1.73,
    bezier = "almostLinear",
})
hl.animation({
    leaf = "fadeOut",
    enabled = true,
    speed = 1.46,
    bezier = "almostLinear",
})
hl.animation({
    leaf = "fade",
    enabled = true,
    speed = 3.03,
    bezier = "quick",
})
hl.animation({
    leaf = "layers",
    enabled = true,
    speed = 3.81,
    bezier = "easeOutQuint",
})
hl.animation({
    leaf = "layersIn",
    enabled = true,
    speed = 4.0,
    bezier = "easeOutQuint",
    style = "fade",
})
hl.animation({
    leaf = "layersOut",
    enabled = true,
    speed = 1.5,
    bezier = "linear",
    style = "fade",
})
hl.animation({
    leaf = "fadeLayersIn",
    enabled = true,
    speed = 1.79,
    bezier = "almostLinear",
})
hl.animation({
    leaf = "fadeLayersOut",
    enabled = true,
    speed = 1.39,
    bezier = "almostLinear",
})
hl.animation({
    leaf = "workspaces",
    enabled = true,
    speed = 1.94,
    bezier = "almostLinear",
    style = "fade",
})
hl.animation({
    leaf = "workspacesIn",
    enabled = true,
    speed = 1.21,
    bezier = "almostLinear",
    style = "fade",
})
hl.animation({
    leaf = "workspacesOut",
    enabled = true,
    speed = 1.94,
    bezier = "almostLinear",
    style = "fade",
})
hl.animation({
    leaf = "zoomFactor",
    enabled = true,
    speed = 7.0,
    bezier = "quick",
})

-- 3-finger workspace gesture
hl.gesture({
    fingers = 3,
    direction = "horizontal",
    scale = 1.0,
    action = "workspace",
})

-- Gesture sensitivity
hl.config({
    gestures = {
        workspace_swipe_distance = 210,
        workspace_swipe_cancel_ratio = 0.2,
        workspace_swipe_min_speed_to_force = 25,
        workspace_swipe_direction_lock = true,
    },
})

-- Apple-like spring
hl.curve("macos", {
    type = "spring",
    mass = 1,
    stiffness = 170,
    damping = 26,
})

-- Workspace animation
hl.animation({
    leaf = "workspaces",
    enabled = true,
    speed = 8,
    spring = "macos",
    style = "slide",
})
