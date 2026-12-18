{ ... }:

{
	flake.modules.nixos.hardware = {
		imports = [
			../hosts/nixlaptop/hardware-configuration.nix
			];
			boot.loader = {
				systemd-boot.enable = true;
				efi.canTouchEfiVariables = true;
			};
		};
	}
