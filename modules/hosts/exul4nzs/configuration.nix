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
      self.nixosModules.skwd-wall
    ];

    # Nix & Flakes
    nix.settings = {
      experimental-features = ["nix-command" "flakes"];
      auto-optimise-store = true;
    };
    nixpkgs.config.allowUnfree = true;

    # Graphics Settings
    hardware.graphics = {
      enable = true;
      enable32Bit = true;
      extraPackages = with pkgs; [
        intel-media-driver
        intel-vaapi-driver
        libvdpau-va-gl
      ];
    };
    services.xserver.videoDrivers = ["nvidia"];
    hardware.nvidia = {
      # Maxwell (GeForce 840M) requires legacy_580 and proprietary kernel modules [1.2.1, 1.2.2, 1.2.3]
      branch = "legacy_580"; # Use `package = config.boot.kernelPackages.nvidiaPackages.legacy_580;` if on pre-26.05 [1.2.1, 1.2.3]
      open = false; # Open kernel modules only support Turing (GTX 16xx/RTX 20xx) and newer [1.2.3, 1.3.1]
      modesetting.enable = true; # Required for Wayland compositors [1.2.1]
      powerManagement.enable = true; # Fixes sleep/resume and saves battery on Optimus laptops [1.3.4]
      nvidiaSettings = true;

      # Optimus PRIME Offload: Intel renders the desktop; NVIDIA wakes up only when requested [1.3.1]
      prime = {
        offload = {
          enable = true;
          enableOffloadCmd = true; # Provides the `nvidia-offload` wrapper command
        };
        intelBusId = "PCI:0:2:0"; # Matches 00:02.0 from your lspci output
        nvidiaBusId = "PCI:4:0:0"; # Matches 04:00.0 from your lspci output
      };
    };

    # Bootloader
    boot.loader.systemd-boot.enable = true;
    boot.loader.efi.canTouchEfiVariables = true;
    boot.kernelPackages = pkgs.linuxPackages;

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

    system.stateVersion = "26.11";
  };
}
