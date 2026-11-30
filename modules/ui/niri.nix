{ config, pkgs, ... }:

{
  # Niri
  programs.niri.enable = true;
  hardware.graphics.enable = true;

  # Automatic Login
  services.greetd = {
    enable = true;

    settings = rec {
      initial_session = {
        command = "${config.programs.niri.package}/bin/niri-session";
        user = "steola";
      };

      default_session = initial_session;
    };
  };

  # Packages
  environment.systemPackages = with pkgs; [
    alacritty
    fuzzel
    lan-mouse
  ];

  # LAN Mouse Autostart
  systemd.user.services.lan-mouse = {
    description = "LAN Mouse";

    wantedBy = [ "graphical-session.target" ];
    bindsTo = [ "graphical-session.target" ];
    after = [ "graphical-session.target" ];

    serviceConfig = {
      ExecStart = "${pkgs.lan-mouse}/bin/lan-mouse --daemon";
      Restart = "on-failure";
    };
  };
}
