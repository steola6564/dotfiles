{ config, pkgs, inputs, ... }:

{
  # Use the already pinned upstream Niri, not the older nixpkgs package.
  programs.niri = {
    enable = true;
    package = inputs.niri.packages.${pkgs.stdenv.hostPlatform.system}.default;
  };
  hardware.graphics.enable = true;

  # Automatic Login (preserve the existing RPi policy).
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

  # Retain fuzzel as an independent fallback launcher.
  environment.systemPackages = with pkgs; [
    alacritty
    fuzzel
    wl-clipboard
    (inputs.niri.inputs.nixpkgs.legacyPackages.${pkgs.stdenv.hostPlatform.system}.xwayland-satellite)
  ];

  programs.firefox.enable = true;
}
