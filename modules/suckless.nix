{pkgs, ...}: {
  home.packages = with pkgs; [
    (pkgs.st.overrideAttrs (old: {
      src = ../config/st;
      patches = [];
      nativeBuildInputs = (old.nativeBuildInputs or []) ++ [pkg-config];
      buildInputs = (old.buildInputs or []) ++ [harfbuzz libXcursor];
    }))
    (pkgs.dmenu.overrideAttrs (_: {
      src = ../config/dmenu;
      patches = [];
    }))
  ];

  xdg.configFile."oxwm" = {
    source = ../config/oxwm;
    recursive = true;
    force = true;
  };
}
