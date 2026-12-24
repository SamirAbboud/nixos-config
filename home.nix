{...}: {
  imports = [
    ./modules/bash.nix
    ./modules/desktop.nix
    ./modules/dev.nix
    ./modules/hyprland.nix
    ./modules/mpv.nix
    ./modules/nvim.nix
    ./modules/rofi.nix
    ./modules/system.nix
    ./modules/suckless.nix
    ./modules/terminal.nix
    ./modules/thunar.nix
    ./modules/vim.nix
  ];
  home.username = "samir";
  home.homeDirectory = "/home/samir";
  home.stateVersion = "26.05";

  home.sessionPath = [
    "$HOME/.cargo/bin"
    "$HOME/.local/bin"
  ];

  home.sessionVariables = {
    NEWT_COLORS = "root=white,black border=blue,black window=white,black shadow=black,black title=magenta,black button=black,blue actbutton=black,cyan compactbutton=white,black checkbox=white,black actcheckbox=black,blue entry=white,black disentry=gray,black label=white,black listbox=white,black actlistbox=black,blue sellistbox=white,blue actsellistbox=black,cyan textbox=white,black acttextbox=black,cyan emptyscale=,gray fullscale=,blue helptext=gray,black roottext=gray,black";

    XDG_STATE_HOME = "$HOME/.local/state";
    XDG_DATA_HOME = "$HOME/.local/share";
    XDG_CONFIG_HOME = "$HOME/.config";
    XDG_CACHE_HOME = "$HOME/.cache";

    XDG_DESKTOP_DIR = "$HOME/Desktop";
    XDG_DOWNLOAD_DIR = "$HOME/Downloads";
    XDG_DOCUMENTS_DIR = "$HOME/Documents";
    XDG_PUBLICSHARE_DIR = "$HOME/Public";
    XDG_MUSIC_DIR = "$HOME/Music";
    XDG_PICTURES_DIR = "$HOME/Pictures";
    XDG_VIDEOS_DIR = "$HOME/Videos";
    XDG_TEMPLATES_DIR = "$HOME/Templates";
  };

  programs.home-manager.enable = true;
  fonts.fontconfig.enable = false;
}
