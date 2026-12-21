{ ... }: {
  xdg.configFile."vim" = {
    source = ../config/vim;
    recursive = true;
    force = true;
  };

  home.file.".vimrc" = {
    source = ../config/vim/vimrc;
    force = true;
  };
}
