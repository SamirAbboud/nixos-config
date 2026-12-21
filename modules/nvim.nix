{ pkgs, ... }: {
  home.packages = with pkgs; [
    neovim
    tree-sitter
    ripgrep
  ];

  xdg.configFile."nvim" = {
    source = ../config/nvim;
    recursive = true;
    force = true;
  };
}
