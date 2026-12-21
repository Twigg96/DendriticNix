{
  description = "My dendritic NixOS configuration";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";

    flake-parts.url = "github:hercules-ci/flake-parts";
  };

  outputs = inputs @ {flake-parts, ...}:
    flake-parts.lib.mkFlake {inherit inputs;} {
      systems = ["x86_64-linux"];

      imports = [
        flake-parts.flakeModules.modules
        ./modules/hosts.nix
        ./modules/hardware.nix
        ./modules/system.nix
        ./modules/desktop.nix
        ./modules/user.nix
        ./modules/wayland.nix
        ./modules/dotfiles.nix
        ./modules/programs.nix
        ./modules/networking.nix
        ./modules/fonts.nix
        ./modules/ui.nix
      ];
    };
}
