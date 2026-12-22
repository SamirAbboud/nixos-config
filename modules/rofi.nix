{ pkgs, lib, config, ... }: {
  home.packages = with pkgs; [
    rofi
  ];

  xdg.configFile."rofi" = {
    source = ../config/rofi;
    recursive = true;
    force = true;
  };

  home.activation.initRofiTheme = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    if [ ! -e "${config.xdg.configHome}/rofi/themes/colors/colors.rasi" ]; then
      ln -sfn \
        "${config.xdg.configHome}/rofi/themes/colors/tokyonight.rasi" \
        "${config.xdg.configHome}/rofi/themes/colors/colors.rasi"
    fi
  '';
}
