{ pkgs, ... }:

{
  xdg.configFile."niri/config.kdl".source = ./config/niri/config.kdl;
  xdg.configFile."alacritty/alacritty.toml".source = ./config/alacritty.toml;

  home.pointerCursor = {
    package = pkgs.bibata-cursors;
    name = "Bibata-Modern-Classic";
    size = 24;
    gtk.enable = true;
  };

  home.sessionVariables.TERMINAL = "alacritty";

  gtk = {
    enable = true;
    theme = {
      name = "adw-gtk3-dark";
      package = pkgs.adw-gtk3;
    };
    iconTheme = {
      name = "Adwaita";
      package = pkgs.adwaita-icon-theme;
    };
  };
}
