{
  flake.modules.nixos.programs = {pkgs, ...}: {
    environment.systemPackages = with pkgs; [
      firefox
      neovim
      git
      kdePackages.dolphin
      kitty
      nixd
      alejandra
      stylua
      black
      basedpyright
      lua-language-server
      go
      gcc
      kdePackages.kio-extras
      samba
      sddm-astronaut
      kdePackages.qtmultimedia
    ];
  };
}
