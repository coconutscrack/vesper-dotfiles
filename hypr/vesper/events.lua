local programs = require("vesper/programs")

hl.on("hyprland.start", function ()
  -- hl.exec_cmd("waybar")
  hl.exec_cmd("awww-daemon")
  hl.exec_cmd("fcitx5")
  -- hl.exec_cmd("ags run -d ~/.config/ags/app")
  -- hl.exec_cmd(programs.terminal, { workspace = "special:terminal silent" })
  -- hl.exec_cmd(programs.musicPlayer)
  -- hl.exec_cmd(programs.notion)
  hl.exec_cmd(programs.browser, { workspace = "1 silent" })
  hl.exec_cmd("hypridle")
end)

hl.on("workspace.created", function(ws)
  if (ws.name == "special:terminal") then
    hl.exec_cmd(programs.terminal, { workspace = "special:terminal silent" })
  end
end)


