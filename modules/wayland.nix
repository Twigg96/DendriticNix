{
  flake.modules.nixos.wayland = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      # Desktop shell and terminal
      quickshell
      kitty

      # Application launcher and notifications
      fuzzel
      mako

      # Wallpaper
      hyprpaper

      # Clipboard
      wl-clipboard

      # Screenshots
      grim
      slurp
    ];
  };
}
