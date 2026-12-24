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
  };

  programs.home-manager.enable = true;
  fonts.fontconfig.enable = false;
}
