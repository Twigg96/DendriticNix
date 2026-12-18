{ lib, ... }:

let
  dotfiles = [
    "hypr"
    "quickshell"
    "kitty"
    "fuzzel"
    "mako"
    "hyprpaper"
		"fish"
  ];
in
{
  flake.modules.nixos.dotfiles = { pkgs, ... }: {
    system.activationScripts.dotfiles = {
      deps = [ "users" ];

      text = ''
        ${pkgs.util-linux}/bin/runuser -u twigg -- ${
          pkgs.writeShellScript "link-dotfiles" ''
            set -eu

            CONFIG_DIR="/home/twigg/.config"
            DOTFILES="/home/twigg/DendriticNix/dotfiles"

            mkdir -p "$CONFIG_DIR"

            ${lib.concatMapStringsSep "\n" (app: ''
              source="$DOTFILES/${app}"
              target="$CONFIG_DIR/${app}"

              if [ ! -d "$source" ]; then
                echo "Dotfiles: Source not found: $source"
              elif [ -L "$target" ]; then
                if [ "$(readlink "$target")" = "$source" ]; then
                  echo "Dotfiles: Already linked: $target"
                else
                  echo "Dotfiles: Existing symlink preserved: $target"
                fi
              elif [ -e "$target" ]; then
                echo "Dotfiles: Existing file or directory preserved: $target"
              else
                ln -s "$source" "$target"
                echo "Dotfiles: Linked $target"
              fi
            '') dotfiles}
          ''
        }
      '';
    };
  };
}
