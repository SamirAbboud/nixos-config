{ pkgs, ... }:

let
  mkBleshTheme = name: colors: ''
    # Ble.sh syntax and autosuggestion colors (${name})
    ble-face -s command_builtin 'fg=#${colors.command}'
    ble-face -s command_alias 'fg=#${colors.command}'
    ble-face -s command_function 'fg=#${colors.command}'
    ble-face -s command_file 'fg=#${colors.command}'
    ble-face -s command_keyword 'fg=#${colors.command}'
    ble-face -s syntax_default 'fg=#${colors.param}'
    ble-face -s syntax_param_expansion 'fg=#${colors.operator}'
    ble-face -s varname_export 'fg=#${colors.operator}'
    ble-face -s varname_readonly 'fg=#${colors.operator}'
    ble-face -s varname_array 'fg=#${colors.operator}'
    ble-face -s argument_option 'fg=#${colors.option}'
    ble-face -s syntax_quoted 'fg=#${colors.quote}'
    ble-face -s syntax_quotation 'fg=#${colors.quote}'
    ble-face -s syntax_delimiter 'fg=#${colors.operator}'
    ble-face -s syntax_expr 'fg=#${colors.operator}'
    ble-face -s syntax_escape 'fg=#${colors.escape}'
    ble-face -s filename_directory 'fg=#${colors.path}'
    ble-face -s filename_directory_sticky 'fg=#${colors.path}'
    ble-face -s filename_link 'fg=#${colors.path}'
    ble-face -s filename_executable 'fg=#${colors.path}'
    ble-face -s filename_other 'fg=#${colors.path}'
    ble-face -s syntax_error 'fg=#${colors.error}'
    ble-face -s command_directory 'fg=#${colors.error}'
    ble-face -s syntax_comment 'fg=#${colors.comment}'
    ble-face -s auto_complete 'fg=#${colors.autosuggestion}'
    ble-face -s region_match 'bg=#${colors.selection}'
    ble-face -s region 'bg=#${colors.selection}'
    ble-face -s region_target 'bg=#${colors.selection}'
  '';

  themes = {
    tokyonight = {
      command = "41a6b5";
      param = "c0caf5";
      option = "e0af68";
      quote = "e0af68";
      operator = "bb9af7";
      escape = "41a6b5";
      path = "7aa2f7";
      error = "f7768e";
      comment = "565f89";
      autosuggestion = "565f89";
      selection = "3b4261";
    };
    tokyodark = {
      command = "38a89d";
      param = "a0a8cd";
      option = "d7a65f";
      quote = "d7a65f";
      operator = "a485dd";
      escape = "38a89d";
      path = "7199ee";
      error = "ee6d85";
      comment = "4a5057";
      autosuggestion = "4a5057";
      selection = "282c34";
    };
    catppuccin = {
      command = "89b4fa";
      param = "cdd6f4";
      option = "f9e2af";
      quote = "a6e3a1";
      operator = "cba6f7";
      escape = "94e2d5";
      path = "74c7ec";
      error = "f38ba8";
      comment = "6c7086";
      autosuggestion = "6c7086";
      selection = "313244";
    };
    gruvbox = {
      command = "8ec07c";
      param = "ebdbb2";
      option = "fabd2f";
      quote = "b8bb26";
      operator = "d3869b";
      escape = "83a598";
      path = "83a598";
      error = "fb4934";
      comment = "928374";
      autosuggestion = "928374";
      selection = "3c3836";
    };
    everforest = {
      command = "83c092";
      param = "d3c6aa";
      option = "dbbc7f";
      quote = "a7c080";
      operator = "d699b6";
      escape = "7fbbb3";
      path = "7fbbb3";
      error = "e67e80";
      comment = "859289";
      autosuggestion = "859289";
      selection = "3d484d";
    };
    nord = {
      command = "88c0d0";
      param = "eceff4";
      option = "ebcb8b";
      quote = "a3be8c";
      operator = "b48ead";
      escape = "8fbcbb";
      path = "81a1c1";
      error = "bf616a";
      comment = "616e88";
      autosuggestion = "616e88";
      selection = "3b4252";
    };
    onedark = {
      command = "56b6c2";
      param = "abb2bf";
      option = "e5c07b";
      quote = "98c379";
      operator = "c678dd";
      escape = "56b6c2";
      path = "61afef";
      error = "e06c75";
      comment = "5c6370";
      autosuggestion = "5c6370";
      selection = "3e4451";
    };
  };
in
{
  home.packages = [
    pkgs.blesh
  ];

  # Declarative ble.sh theme definitions in ~/.config/blesh/themes/
  xdg.configFile = builtins.listToAttrs (
    map (name: {
      name = "blesh/themes/${name}.sh";
      value = {
        text = mkBleshTheme name themes.${name};
      };
    }) (builtins.attrNames themes)
  );

  programs.bash = {
    enable = true;
    enableCompletion = true;

    # Persistent command history and deduplication
    historySize = 10000;
    historyFileSize = 20000;
    historyControl = [ "ignoredups" "erasedups" "ignorespace" ];
    shellOptions = [
      "histappend"
      "checkwinsize"
      "autocd"
      "globstar"
    ];

    sessionVariables = {
      STARSHIP_CONFIG = "$HOME/.config/starship/config.toml";
    };

    shellAliases = {
      # General Utilities
      code = "codium";
      zed = "zeditor";
      ht = "htop";
      cls = "clear";

      # File Navigation (eza)
      ls = "eza -a --icons=auto";
      ll = "eza -lh --icons=auto --git";
      la = "eza -lah --icons=auto --git";
      lt = "eza -a --tree --level=1 --icons=auto";

      # Git Workflow
      ga = "git add .";
      gc = "git commit -m";
      gi = "git init";
      gs = "git status";
      gp = "git push";
      gl = "git log";
      nah = "git reset --hard && git clean -df";

      # System Utilities
      nrs = "sudo nixos-rebuild switch --flake ~/Code/nixos-config#nixos --impure";
    };

    initExtra = ''
      # =========================================================================
      # PATHS & TOOL INTEGRATIONS
      # =========================================================================
      case ":$PATH:" in
        *":$HOME/.local/bin:"*) ;;
        *) export PATH="$HOME/.local/bin:$PATH" ;;
      esac

      case ":$PATH:" in
        *":$HOME/.cargo/bin:"*) ;;
        *) export PATH="$HOME/.cargo/bin:$PATH" ;;
      esac

      # Automatic Node.js version switching on directory change
      if command -v fnm >/dev/null 2>&1; then
        eval "$(fnm env --use-on-cd --shell bash)"
      fi

      # Starship prompt
      if command -v starship >/dev/null 2>&1; then
        eval "$(starship init bash)"
      fi

      # Smart directory jumping and fuzzy finder keybindings
      if command -v zoxide >/dev/null 2>&1; then
        eval "$(zoxide init bash)"
      fi

      if command -v fzf >/dev/null 2>&1; then
        eval "$(fzf --bash)"
      fi

      # Cached Bash completions for the dar CLI
      if command -v dar >/dev/null 2>&1; then
        _dar_comp="$HOME/.local/share/bash-completion/completions/dar"
        if [[ ! -f "$_dar_comp" || "$(command -v dar)" -nt "$_dar_comp" ]]; then
          mkdir -p "$(dirname "$_dar_comp")"
          dar completions bash > "$_dar_comp" 2>/dev/null || true
        fi
        [[ -r "$_dar_comp" ]] && source "$_dar_comp"
        unset _dar_comp
      fi

      # =========================================================================
      # HELPER FUNCTIONS
      # =========================================================================

      # System Fetch Wrapper
      sf() {
        local config="$HOME/.config/sfetch/config.toml"
        case "''${1:-}" in
          --minimal)
            config="$HOME/.config/sfetch/minimal.toml"
            shift
            ;;
          --long)
            config="$HOME/.config/sfetch/long.toml"
            shift
            ;;
        esac
        command sfetch --config "$config" "$@"
      }

      # Global Theme Switcher
      theme-switch() {
        "$HOME/.local/bin/theme" "$@"
        if [[ $? -eq 0 && -r "$HOME/.config/blesh/theme.sh" ]]; then
          source "$HOME/.config/blesh/theme.sh"
        fi
      }

      # Btrfs Snapshot Management
      snap-create() {
        sudo btrfs subvolume snapshot -r / "/snapshots/root-$(date +%Y-%m-%d-%H%M)"
      }

      snap-list() {
        sudo btrfs subvolume list -s /
      }

      snap-del() {
        if [[ -z "''${1:-}" ]]; then
          echo "Error: Please specify snapshot path or pattern."
          return 1
        fi
        sudo btrfs subvolume delete "$1"
      }

      # Lenovo Battery Conservation Management
      battery-status() {
        local node="/sys/bus/platform/drivers/ideapad_acpi/VPC2004:00/conservation_mode"
        if [[ ! -f "$node" ]]; then
          echo "Error: Lenovo conservation mode path not found."
          return 1
        fi

        if [[ "$(cat "$node")" -eq 1 ]]; then
          echo "Conservation Mode: ENABLED (Capped at ~80%)"
        else
          echo "Conservation Mode: DISABLED (Full Charging ~100%)"
        fi
      }

      battery-toggle() {
        local node="/sys/bus/platform/drivers/ideapad_acpi/VPC2004:00/conservation_mode"
        if [[ ! -f "$node" ]]; then
          echo "Error: Lenovo conservation mode path not found."
          return 1
        fi

        if [[ "$(cat "$node")" -eq 1 ]]; then
          echo 0 | sudo tee "$node" >/dev/null && echo "Switched to: Full Charging ENABLED (100%)"
        else
          echo 1 | sudo tee "$node" >/dev/null && echo "Switched to: Conservation Mode ENABLED (80%)"
        fi
      }

      # Local overrides (not managed by Home Manager)
      [[ -f "$HOME/.bashrc.local" ]] && source "$HOME/.bashrc.local"

      # =========================================================================
      # INTERACTIVE LINE EDITOR (BLE.SH)
      # =========================================================================
      if [[ $- == *i* && -r "${pkgs.blesh}/share/blesh/ble.sh" ]]; then
        # Link active ble.sh theme from saved theme state if not yet initialized
        if [[ ! -e "$HOME/.config/blesh/theme.sh" ]]; then
          _cur_theme="$(cat "$HOME/.local/state/nvim/theme" 2>/dev/null || echo "tokyonight")"
          if [[ -r "$HOME/.config/blesh/themes/$_cur_theme.sh" ]]; then
            ln -sfn "$HOME/.config/blesh/themes/$_cur_theme.sh" "$HOME/.config/blesh/theme.sh"
          fi
          unset _cur_theme
        fi

        source "${pkgs.blesh}/share/blesh/ble.sh" --noattach
        bleopt exec_errexit_mark=
        bleopt exec_elapsed_mark=
        [[ -r "$HOME/.config/blesh/theme.sh" ]] && source "$HOME/.config/blesh/theme.sh"
        ble-attach
      fi
    '';
  };

  # Case-insensitive tab completion and prefix-filtered history navigation
  programs.readline = {
    enable = true;
    variables = {
      completion-ignore-case = true;
      completion-map-case = true;
      show-all-if-ambiguous = true;
      colored-stats = true;
      visible-stats = true;
      mark-symlinked-directories = true;
    };
    bindings = {
      "\\e[A" = "history-search-backward";
      "\\e[B" = "history-search-forward";
    };
  };
}
