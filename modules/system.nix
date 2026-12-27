{pkgs, ...}: {
  home.packages = with pkgs; [
    # Desktop, Hardware & System Utilities
    brightnessctl
    playerctl
    libnotify
    psmisc
    blueman
    networkmanagerapplet
    mission-center
    powertop
    sassc
    pulseaudio
    woeusb-ng
    ntfs3g
    file
    smem

    # Wayland Screen & Clipboard Tools
    wl-clipboard
    cliphist
    wl-clip-persist
    wtype
    grim
    slurp
    wf-recorder
  ];
}
