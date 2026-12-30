{self, ...}: {
  flake.nixosModules.exul4nzsConfiguration = {
    config,
    pkgs,
    ...
  }: {
    imports = [
      self.nixosModules.exul4nzsHardware
      self.nixosModules.cli
      self.nixosModules.umbriel
      self.nixosModules.greeter
      self.nixosModules.applications
      self.nixosModules.nvf
    ];

    # Nix & Flakes
    nix.settings = {
      experimental-features = ["nix-command" "flakes"];
      auto-optimise-store = true;
    };
    nixpkgs.config.allowUnfree = true;

    # Bootloader
    boot.loader.systemd-boot.enable = true;
    boot.loader.efi.canTouchEfiVariables = true;

    # Networking
    networking.hostName = "exul4nzs";
    networking.networkmanager.enable = true;

    # Timezone & Locale
    time.timeZone = "Asia/Manila";
    i18n.defaultLocale = "en_PH.UTF-8";
    i18n.extraLocaleSettings = {
      LC_ADDRESS = "fil_PH";
      LC_IDENTIFICATION = "fil_PH";
      LC_MEASUREMENT = "fil_PH";
      LC_MONETARY = "fil_PH";
      LC_NAME = "fil_PH";
      LC_NUMERIC = "fil_PH";
      LC_PAPER = "fil_PH";
      LC_TELEPHONE = "fil_PH";
      LC_TIME = "fil_PH";
    };

    # Keymap
    services.xserver.xkb = {
      layout = "ph";
      variant = "";
    };

    services.gvfs.enable = true;
    services.udisks2.enable = true;

    # User Account
    users.users.exul4nzs = {
      isNormalUser = true;
      description = "Bartley Josh";
      extraGroups = ["networkmanager" "wheel" "video"];
    };

    users.defaultUserShell = pkgs.zsh;

    nix.gc = {
      automatic = true;
      dates = "weekly";
      options = "--delete-older-than 7d";
    };

    boot.kernelParams = [
      "i8042.nokbd"
      "reboot=pci"
    ];

    nix.settings.experimental-features = "nix-command flakes";

    system.stateVersion = "26.11";
  };
}
