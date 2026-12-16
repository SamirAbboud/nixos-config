{ ... }:

{
  programs.kitty = {
    enable = true;

    # Load active theme managed dynamically by ~/.local/bin/theme
    extraConfig = ''
      include theme.conf
    '';

    font = {
      name = "JetBrainsMono Nerd Font";
      size = 12.8;
    };

    settings = {
      bold_font = "auto";
      italic_font = "auto";
      bold_italic_font = "auto";

      # Window
      remember_window_size = "no";
      window_padding_width = 10;
      dynamic_background_opacity = "no";
      hide_window_decorations = "yes";

      # Cursor
      cursor_shape = "underline";
      cursor_blink_interval = "0.53";
      cursor_trail = 3;

      # Selection & General
      copy_on_select = "clipboard";
      enable_audio_bell = "no";
      shell_integration = "disabled";
      disable_ligatures = "never";
      url_style = "curly";
      confirm_os_window_close = 0;
      sync_to_monitor = "no";
      repaint_delay = 8;
      input_delay = 3;

      # Transparency
      background_opacity = "0.9";

      # Scrollbar
      scrollbar_handle_opacity = 0;
      scrollbar_track_opacity = 0;
      scrollbar_track_hover_opacity = 0;

      # Remote reload support for ~/.local/bin/theme
      allow_remote_control = "yes";
    };
  };

  # Declarative theme directories for Kitty and Starship
  xdg.configFile = {
    "kitty/themes" = {
      source = ../config/kitty/themes;
      recursive = true;
    };
    "starship/themes" = {
      source = ../config/starship/themes;
      recursive = true;
    };
  };
}
