{pkgs, ...}: {
  home.pointerCursor = {
    enable = true;
    name = "Bibata-Modern-Ice";
    package = pkgs.bibata-cursors;
    size = 24;
    gtk.enable = true;
    x11.enable = true;
  };

  xresources.properties = {
    "Xft.dpi" = 96;
  };

  home.packages = with pkgs; [
    # GUI Apps
    firefox
    google-chrome
    brave
    telegram-desktop
    vscodium
    zed-editor
    loupe
    gnome-text-editor
    pavucontrol
    yaak

    # Desktop Environment
    xdg-user-dirs
    nwg-look
    kdePackages.qtstyleplugin-kvantum
    qt6Packages.qt6ct
    gtk3
    glib
    gsettings-desktop-schemas

    # X11 / oxwm
    xwallpaper
    xclip
    haskellPackages.greenclip
    maim
    picom
    xkblayout-state
    i3lock-color
    imagemagick
    xss-lock
    dunst
    xdotool
  ];

  xdg.configFile."dunst/dunstrc".text = ''
    [global]
      font = JetBrainsMono Nerd Font 10
      origin = top-right
      offset = 12x36
      width = 300
      frame_width = 2
      frame_color = "#7aa2f7"
      separator_color = frame
      corner_radius = 6
      padding = 10
      horizontal_padding = 12
      icon_position = left
      max_icon_size = 32

    [urgency_low]
      background = "#1a1b26"
      foreground = "#a9b1d6"
      frame_color = "#414868"
      timeout = 4

    [urgency_normal]
      background = "#1a1b26"
      foreground = "#c0caf5"
      frame_color = "#7aa2f7"
      timeout = 5

    [urgency_critical]
      background = "#1a1b26"
      foreground = "#f7768e"
      frame_color = "#f7768e"
      timeout = 0
  '';

  xdg.configFile."autowalls" = {
    source = ../config/autowalls;
    recursive = true;
  };

  xdg.configFile."picom" = {
    source = ../config/picom;
    recursive = true;
  };
}
