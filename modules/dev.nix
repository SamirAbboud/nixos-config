{ pkgs, pkgsUnstable, ... }: {
  home.packages = with pkgs; [
    # Nix
    nil
    alejandra

    # Lua
    lua-language-server
    stylua

    # Shell
    bash-language-server
    shfmt
    shellcheck
    fish-lsp

    # C / C++
    clang-tools
    gcc
    (pkgs.runCommand "clang-only" {} ''
      mkdir -p $out/bin
      ln -s ${pkgs.clang}/bin/clang $out/bin/clang
      ln -s ${pkgs.clang}/bin/clang++ $out/bin/clang++
    '')
    lld
    gnumake
    cmake
    perl

    # Go & Zig
    go
    gopls
    gotools
    zig
    zls

    # Python
    pyright
    (python3.withPackages (ps: with ps; [
      psutil
      black
      isort
      autoflake
    ]))

    # Node / PHP
    fnm
    php
    intelephense
    phpPackages.composer

    # HTML, CSS, JSON Language Servers & Formatter
    vscode-langservers-extracted
    prettierd
    js-beautify

    # JS/TS, Vue, Tailwind LSPs
    vtsls
    vue-language-server
    tailwindcss-language-server

    # Blade & Liquid Tooling
    blade-formatter
    shopify-cli
    djlint

    # YAML & Markdown Language Servers
    yaml-language-server
    marksman

    # API
    httpie
    httpie-desktop
  ] ++ (with pkgsUnstable; [
    # Rust
    cargo
    rustc
    rust-analyzer
    clippy
    rustfmt
  ]);
}
