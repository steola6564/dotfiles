{ inputs, ... }:

{
  imports = [ inputs.noctalia.homeModules.default ];

  # Niri uses graphical-session.target. Do not also spawn Noctalia in KDL.
  wayland.systemd.target = "graphical-session.target";

  programs.noctalia = {
    enable = true;
    systemd.enable = true;
    checkConfig = true;

    settings = {
      # Based on SeniorMatthew's left-side bar; no laptop-specific widgets.
      bar = {
        order = [ "default" ];
        default = {
          position = "left";
          margin_edge = 0;
          margin_ends = 0;
          radius = 0;
          scale = 1.15;
          thickness = 36;
          reserve_space = true;
          compositor_blur = false;
          start = [ "launcher" "workspaces" ];
          center = [ "clock" ];
          end = [ "tray" "notifications" "network" "volume" "control-center" "session" ];
        };
      };

      accessibility.ui_scale = 1.2;
      shell = {
        font_family = "JetBrainsMono Nerd Font Mono";
        animation.enabled = false;
      };

      theme = {
        mode = "dark";
        source = "builtin";
        builtin = "Catppuccin";
        templates.builtin_ids = [ "niri" ];
      };

      dock.enabled = false;
      # Keep the information display active when there is no local input.
      idle.behavior = {
        lock = { action = "lock"; timeout = 600; enabled = false; };
        screen-off = { action = "screen_off"; timeout = 660; enabled = false; };
      };
    };
  };
}
