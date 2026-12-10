local home = os.getenv("HOME") or ""

hl.monitor({
  output   = "",
  mode     = "preferred",
  position = "auto",
  scale    = 1.0,
})

hl.bind("SUPER + SHIFT + Q", hl.dsp.exit())

hl.bind("SUPER + Q", hl.dsp.window.close())
hl.bind("SUPER + SEMICOLON", hl.dsp.window.float())
hl.bind("SUPER + mouse:272", hl.dsp.window.drag())
hl.bind("SUPER + mouse:273", hl.dsp.window.resize())

hl.bind("SUPER + W", hl.dsp.exec_cmd("pkill waybar || waybar"))
hl.bind("SUPER + SPACE", hl.dsp.exec_cmd("pkill rofi || rofi -show drun"))

hl.bind("SUPER + RETURN", hl.dsp.exec_cmd("kitty"))
hl.bind("SUPER + E",     hl.dsp.exec_cmd("brave"))
hl.bind("SUPER + F",     hl.dsp.exec_cmd("nautilus"))
hl.bind("SUPER + M",     hl.dsp.exec_cmd("kitty btop"))

hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 10%+"))
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 10%-"))
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl set 10%+"))
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl set 10%-"))
hl.bind("SHIFT + XF86AudioRaiseVolume", hl.dsp.exec_cmd("brightnessctl set 10%+"))
hl.bind("SHIFT + XF86AudioLowerVolume", hl.dsp.exec_cmd("brightnessctl set 10%-"))

for w = 1, 5 do
  hl.bind("SUPER + " .. w, hl.dsp.focus({ workspace = w }))
  hl.bind("SUPER + SHIFT + " .. w, hl.dsp.window.move({ workspace = w }))
end

hl.config({
  general = {
    border_size = 2,

    gaps_in = 16,
    gaps_out = 16,

    col = {
      active_border = 0xffff5555,
      inactive_border = 0x80ff5555,
    },
  },
  decoration = {
    rounding = 16,
  },

  input = {
    touchpad = {
      disable_while_typing = false,
      natural_scroll = true,
    },
  },
})

hl.on("hyprland.start", function()
  hl.exec_cmd("pipewire & wireplumber & pipewire-pulse")
  hl.exec_cmd("awww-daemon")
  hl.exec_cmd("waybar")
end)

hl.curve(
  "spider",
  {
    type = "bezier",
    points = {
      { 0.75, -0.5 },
      { 0.25,  1.5 },
    },
  }
)

hl.animation({ leaf = "workspaces", enabled = true, speed = 10, bezier = "spider" })
hl.animation({ leaf = "windows",    enabled = true, speed = 10, bezier = "spider" })
