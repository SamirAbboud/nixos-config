{ pkgs, ... }: {
  home.packages = with pkgs; [
    mpv
    ffmpeg
  ];

  xdg.configFile."mpv" = {
    source = ../config/mpv;
    recursive = true;
    force = true;
  };
}
