{ lib, pkgs, ... }:

{
  # Open WebUI (system-level service, serves chat UI on http://127.0.0.1:8080)
  services.open-webui = {
    enable = true;
    port = 8080;
    environment = {
      OLLAMA_BASE_URL = "http://127.0.0.1:11434";
      ANONYMIZED_TELEMETRY = "False";
      DO_NOT_TRACK = "True";
    };
  };

  # Don't start Open WebUI automatically at boot
  systemd.services.open-webui.wantedBy = lib.mkForce [ ];

  home-manager.users.samir = { ... }: {
    # Ollama (local LLM backend)
    services.ollama = {
      enable = true;
      package = pkgs.ollama-vulkan;
      environmentVariables = {
        OLLAMA_KEEP_ALIVE = "5m";
        OLLAMA_NUM_PARALLEL = "1";
        # OLLAMA_IGPU_ENABLE = "1";
      };
    };

    # Don't start Ollama automatically at login
    systemd.user.services.ollama.Install.WantedBy = lib.mkForce [ ];

    # OpenCode (terminal AI coding agent wired to local Ollama)
    home.packages = with pkgs; [
      opencode
    ];

    xdg.configFile."opencode/opencode.json".text = builtins.toJSON {
      shell = "bash";
      share = "disabled";
      provider = {
        ollama = {
          npm = "@ai-sdk/openai-compatible";
          name = "Ollama (Local)";
          options = {
            baseURL = "http://127.0.0.1:11434/v1";
          };
          models = {
            "qwen2.5-coder:7b" = {
              name = "Qwen 2.5 Coder 7B (Local)";
            };
          };
        };
      };
    };
  };
}
