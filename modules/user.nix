{
  flake.modules.nixos.user = {pkgs, ...}: {
    users.users.twigg = {
      isNormalUser = true;
      description = "twigg";

      extraGroups = [
        "networkmanager"
        "wheel"
      ];

      shell = pkgs.fish;
    };

		programs.fish.enable = true;
  };
}
