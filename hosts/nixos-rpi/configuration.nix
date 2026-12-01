{ config, lib, pkgs, inputs, ... }:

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

    # UI & Audio
    #../../modules/ui/niri.nix
    #../../modules/ui/fonts.nix
    #../../modules/audio/pipewire.nix

  ];

  # RPi-only Home Manager configuration. Other hosts are unchanged.
  #home-manager.extraSpecialArgs = { inherit inputs; };
  #home-manager.users.steola.imports = [ ../../profiles/home/rpi.nix ];

  # Use Noctalia's documented binary cache (a cache miss can still build locally).
  #nix.settings = {
  #  extra-substituters = [ "https://noctalia.cachix.org" ];
  #  extra-trusted-public-keys = [ "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4=" ];
  #};

  # LAN Mouse: allow incoming UDP only through Tailscale.
  #networking.firewall.interfaces.tailscale0.allowedUDPPorts = [ 4242 ];

  # Bootloader
  boot.loader.grub.enable = false;
  boot.loader.generic-extlinux-compatible.enable = true;

  # Host
  networking.hostName = "nixos-rpi";

  system.stateVersion = "25.05";
}
