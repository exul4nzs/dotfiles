{ inputs, self, ... }: {
  perSystem = { pkgs, ... }: {
    packages.umbriel = inputs.wrapper-modules.wrappers.umbriel.wrap {
      inherit pkgs;
      package = inputs.umbriel.packages.${pkgs.stdenv.hostPlatform.system}.default;
      settings = builtins.fromTOML (builtins.readFile ./umbriel.toml);
    };
  };

  flake.nixosModules.umbriel = { pkgs, ... }: {
    imports = [ inputs.umbriel.nixosModules.default ];

    programs.umbriel = {
      enable = true;
      package = self.packages.${pkgs.stdenv.hostPlatform.system}.umbriel;
    };

    # Required so bare commands in umbriel.toml ("noctalia", "kitty", "luciole", "kando") work
    environment.systemPackages = with pkgs; [
      ghostty
      kitty
      kando
      wl-clipboard
      grim
      slurp
      playerctl
      self.packages.${pkgs.stdenv.hostPlatform.system}.noctalia
      self.packages.${pkgs.stdenv.hostPlatform.system}.luciole
    ];

    networking.networkmanager.enable = true;
    hardware.bluetooth.enable = true;
    services.upower.enable = true;
    programs.firefox.enable = true;
    services.power-profiles-daemon.enable = true;
  };
}
