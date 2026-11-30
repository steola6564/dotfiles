{ config, lib, pkgs, ... }:

{
  imports = [
    ./hardware-configuration.nix

    # System
    ../../modules/system/base.nix

    # Networking
    ../../modules/networking/common.nix
    ../../modules/networking/tailscale.nix

    # Users
    ../../modules/users/steola.nix

    # Packages & Services
    ../../modules/pkgs/common.nix
    ../../modules/services/common.nix

    # Home Manager
    ../../modules/home-manager.nix

    ../../modules/ui/niri.nix

  ];

  # Bootloader
  boot.loader.grub.enable = false;
  boot.loader.generic-extlinux-compatible.enable = true;

  # Host
  networking.hostName = "nixos-rpi";

  system.stateVersion = "25.05";
}
