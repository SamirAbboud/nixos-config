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

  programs.home-manager.enable = true;
  fonts.fontconfig.enable = false;
}
