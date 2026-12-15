local mainMod = "SUPER" -- Sets "Windows" key as main modifier

hl.layer_rule({
	name = "wisp-overlay",
	match = {
    namespace = "wisp-overlay"
	},
  blur = true,
  ignore_alpha = 0.1,
  xray = true,
  order = 3
})

hl.bind("XF86MonBrightnessUp", hl.dsp.global("quickshell:brightness-up"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.global("quickshell:brightness-down"), { locked = true, repeating = true })
hl.bind(
  "XF86AudioRaiseVolume",
  hl.dsp.global("quickshell:raise-volume"),
  { locked = true, repeating = true }
)
hl.bind(
  "XF86AudioLowerVolume",
  hl.dsp.global("quickshell:lower-volume"),
  { locked = true, repeating = true }
)
hl.bind(
  "XF86AudioMute",
  hl.dsp.global("quickshell:mute"),
  { locked = true, repeating = true }
)

hl.bind(mainMod .. " + COMMA", hl.dsp.global("quickshell:toggle-overlay"))
hl.bind(mainMod .. " + SPACE", hl.dsp.global("quickshell:toggle-applauncher"))

hl.on("hyprland.start", function ()
  hl.exec_cmd("qs -c ~/Projects/wisp")
end)
