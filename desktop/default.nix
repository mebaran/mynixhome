{pkgs, ...}: {
  imports = [
    ./niri-base.nix
    ./noctalia.nix
    ./paseo.nix
  ];

  home.packages = with pkgs; [
    dconf
    file-roller
    mpv
    _1password-gui
  ];

  # Run nixpkgs Electron/Chromium apps (1Password, VS Code, ...) natively on
  # Wayland. environment.d is read by the systemd user manager, which
  # niri-session runs niri under, so every app niri spawns inherits it.
  systemd.user.sessionVariables.NIXOS_OZONE_WL = "1";

  xdg.terminal-exec = {
    enable = true;
    settings.default = ["com.mitchellh.ghostty.desktop"];
  };

  programs.ghostty = {
    enable = true;
    enableZshIntegration = true;
    settings = {
      "gtk-single-instance" = true;
      "quit-after-last-window-closed" = false;
    };
  };
}
