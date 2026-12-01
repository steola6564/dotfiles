{ inputs, ... }:

{
  imports = [ inputs.lan-mouse.homeManagerModules.default ];

  programs.lan-mouse = {
    enable = true;
    systemd = true;
    # Keep existing runtime config/fingerprints; do not invent peer identities.
  };

  # The pinned upstream module only wires Sway/Hyprland targets by default.
  systemd.user.services.lan-mouse = {
    Unit = {
      After = [ "graphical-session.target" ];
      PartOf = [ "graphical-session.target" ];
    };
    Service.Restart = "on-failure";
    Install.WantedBy = [ "graphical-session.target" ];
  };
}
