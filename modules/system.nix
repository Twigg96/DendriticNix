{
  flake.modules.nixos.system = {
    #System Settings
    time.timeZone = "America/New_York";
    i18n.defaultLocale = "en_US.UTF-8";
    #Networking
    networking.networkmanager.enable = true;
    # Enable CUPS to print documents.
    services.printing.enable = true;
    # Enable sound with pipewire.
    services.pulseaudio.enable = false;
    security.rtkit.enable = true;
    services.pipewire = {
      enable = true;
      alsa.enable = true;
      alsa.support32Bit = true;
      pulse.enable = true;
    };
    #Allow Unfree
    nixpkgs.config.allowUnfree = true;
    #SMB
    services.samba = {
      enable = true;
      openFirewall = true;
      # nmbd is enabled by default for NetBIOS name resolution
    };
    # Git
    programs.git = {
      enable = true;
      config = {
        user.name = "Twigg96";
        user.email = "96mhalwig@gmail.com";
        init.defaultBranch = "main";
        pull.rebase = true;
        push.autoSetupRemote = true;
      };
    };
    programs.ssh = {
      startAgent = true;
      extraConfig = ''              
        				AddKeystoAgent yes
      '';
    };

    # Helps Windows machines discover your NixOS SMB share
    services.samba-wsdd = {
      enable = true;
      openFirewall = true;
    };

    # Helps macOS (Finder) and Linux file managers (Dolphin, Nautilus) discover shares via mDNS
    services.avahi = {
      enable = true;
      nssmdns4 = true;
      openFirewall = true;
      settings = {
        publish = {
          "disable-publishing" = true;
          publish-addresses = false;
        };
      };
      extraServiceFiles."smb.service" = ''
        <?xml version="1.0" standalone='no'?><!--*-nxml-*-->
        <!DOCTYPE service-group SYSTEM "avahi-service.dtd">
        <service-group>
          <name replace-wildcards="yes">%h</name>
          <service>
            <type>_smb._tcp</type>
            <port>445</port>
          </service>
        </service-group>
      '';
    };

    nix.settings.experimental-features = [
      "nix-command"
      "flakes"
    ];
  };
}
