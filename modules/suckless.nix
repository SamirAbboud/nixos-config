{pkgs, ...}: {
  home.packages = with pkgs; [
    (pkgs.st.overrideAttrs (old: {
      src = ../config/st;
      patches = [];
      nativeBuildInputs = (old.nativeBuildInputs or []) ++ [pkg-config];
      buildInputs = (old.buildInputs or []) ++ [harfbuzz libXcursor];
    }))
    (pkgs.dmenu.overrideAttrs (old: {
      src = ../config/dmenu;
      patches = [];
      postInstall = (old.postInstall or "") + ''
        install -Dm755 dmenu-apps $out/bin/dmenu-apps
      '';
    }))
  ];

  xdg.configFile."oxwm" = {
    source = ../config/oxwm;
    recursive = true;
    force = true;
  };
}
