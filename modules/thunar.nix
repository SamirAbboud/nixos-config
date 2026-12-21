{ pkgs, ... }: {
  home.packages = with pkgs; [
    thunar
    thunar-archive-plugin
    thunar-volman
    tumbler
    ffmpegthumbnailer
    xfconf
  ];

  xdg.configFile = {
    "Thunar" = {
      source = ../config/Thunar;
      recursive = true;
      force = true;
    };
    "xfce4" = {
      source = ../config/xfce4;
      recursive = true;
      force = true;
    };
  };
}
