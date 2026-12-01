{ inputs, ... }:

{
  home-manager.users.steola = {
    imports = [
      inputs.lan-mouse.homeManagerModules.default
    ];

    programs.lan-mouse = {
      enable = true;
      launchd = true;
    };
  };
}
