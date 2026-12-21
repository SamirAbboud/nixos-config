{ pkgs, lib, config, ... }: {
  home.packages = with pkgs; [
    hypridle
    hyprlock
    waybar
    swaynotificationcenter
    awww
  ];

  xdg.configFile = {
    "hypr" = {
      source = ../config/hypr;
      recursive = true;
      force = true;
    };

    ".face.jpg" = {
      source = ../config/.face.jpg;
      force = true;
    };

    "waybar" = {
      source = ../config/waybar;
      recursive = true;
      force = true;
    };

    "swaync" = {
      source = ../config/swaync;
      recursive = true;
      force = true;
    };
  };

  home.activation.initWaybarSwayncThemes = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    if [ ! -e "${config.xdg.configHome}/waybar/colors.css" ]; then
      ln -sfn "${config.xdg.configHome}/waybar/themes/tokyonight.css" "${config.xdg.configHome}/waybar/colors.css"
    fi
    if [ ! -e "${config.xdg.configHome}/swaync/colors.css" ]; then
      ln -sfn "${config.xdg.configHome}/swaync/themes/tokyonight.css" "${config.xdg.configHome}/swaync/colors.css"
    fi
  '';
}
