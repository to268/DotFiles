local home = os.getenv("HOME")

hl.on("hyprland.start", function ()
  hl.exec_cmd("hypridle")
  hl.exec_cmd(home .. "/.config/hypr/start.sh")
  hl.exec_cmd(home .. "/.config/hypr/handle_events.sh")
end)
