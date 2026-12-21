{
  flake.modules.nixos.desktop = {pkgs, ...}: let
    custom-astronaut =
      (pkgs.sddm-astronaut.override {
        embeddedTheme = "astronaut";
        themeConfig = {
          # Use a local image inside your flake repo (must be a string, not a raw path)
          Background = "Backgrounds/custom.jpg";
          FormPosition = "center";
          HaveFormBackground = "false";
          PartialBlur = "false";
          FullBlur = "false";
          Blur = "0";
          Font = "JetBrainsMono Nerd Font";
          FontSize = "11";
        };
      }).overrideAttrs (prev: {
        postInstall =
          (prev.postInstall or "")
          + ''
            					chmod +w $out/share/sddm/themes/sddm-astronaut-theme/Backgrounds
                      cp ${../dotfiles/hypr/Pictures/shStreet.jpg} $out/share/sddm/themes/sddm-astronaut-theme/Backgrounds/custom.jpg
          '';
      });
  in {
    programs.hyprlock.enable = true;
    programs.hyprland.enable = true;

    environment.systemPackages = [
      custom-astronaut
    ];

    services.displayManager.sddm = {
      enable = true;
      wayland = {
        enable = true;
        compositor = "kwin";
      };
      package = pkgs.kdePackages.sddm;
      theme = "sddm-astronaut-theme";

      extraPackages = with pkgs; [
        custom-astronaut
        kdePackages.qtmultimedia
        kdePackages.qtsvg
        kdePackages.qtvirtualkeyboard
      ];
    };
  };
}
