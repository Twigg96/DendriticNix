{
  inputs,
  self,
  ...
}: {
  flake.modules.nixos.nixlaptop = {
    imports = [
      self.modules.nixos.hardware
      self.modules.nixos.system
      self.modules.nixos.desktop
      self.modules.nixos.user
      self.modules.nixos.wayland
      self.modules.nixos.dotfiles
      self.modules.nixos.programs
      self.modules.nixos.wayland
      self.modules.nixos.fonts
      self.modules.nixos.networking
      self.modules.nixos.ui
    ];

    networking.hostName = "nixlaptop";
    system.stateVersion = "26.11";
  };

  flake.nixosConfigurations.nixlaptop = inputs.nixpkgs.lib.nixosSystem {
    system = "x86_64-linux";

    modules = [
      self.modules.nixos.nixlaptop
    ];
  };
}
