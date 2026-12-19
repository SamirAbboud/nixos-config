{pkgs, ...}: {
  home.packages = with pkgs; [
    (pkgs.st.overrideAttrs (old: {
      src = ../config/st;
      patches = [];
      nativeBuildInputs = (old.nativeBuildInputs or []) ++ [pkg-config];
      buildInputs = (old.buildInputs or []) ++ [harfbuzz libXcursor];
    }))
    (makeDesktopItem {
      name = "st";
      desktopName = "st";
      genericName = "Terminal";
      comment = "Simple terminal emulator for X";
      exec = "st";
      icon = "utilities-terminal";
      terminal = false;
      categories = ["System" "TerminalEmulator"];
    })
    (pkgs.dmenu.overrideAttrs (old: {
      src = ../config/dmenu;
      patches = [];
      postInstall = (old.postInstall or "") + ''
        for script in scripts/*; do
          install -Dm755 "$script" "$out/bin/$(basename "$script")"
        done
      '';
    }))
  ];

  xdg.configFile."oxwm" = {
    source = ../config/oxwm;
    recursive = true;
    force = true;
  };
}
