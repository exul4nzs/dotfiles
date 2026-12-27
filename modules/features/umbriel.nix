{ inputs, self, ... }: {
  perSystem = { pkgs, self', lib, ... }: {
    packages.umbriel = inputs.wrapper-modules.wrappers.umbriel.wrap {
      inherit pkgs;
      package = inputs.umbriel.packages.${pkgs.stdenv.hostPlatform.system}.default;
      settings = {
        general.autostart = [ (lib.getExe self'.packages.noctalia) ];

        appearance = {
          prefer_no_csd = true;
          border_width = 2;
          corner_radius = 10;
          blur = {
            enabled = true;
            optimized = true;
            passes = 2;
            radius = 3;
          };
        };

        window_rule = [
          {
            match.app_id = "^dev\\.noctalia\\.Noctalia$";
            default_floating = true;
            default_size = [ 1020 900 ];
          }
        ];

        keybinds = {
          "Mod+Return" = "spawn ${lib.getExe pkgs.kitty}";
          "Mod+E" = "spawn ${lib.getExe self'.packages.luciole}";
          "Mod+Q" = "window-close";
          "Mod" = "spawn ${lib.getExe self'.packages.noctalia} msg panel-toggle launcher";
        };
      };
    };
  };

  flake.nixosModules.umbriel = { pkgs, ... }: {
    imports = [ inputs.umbriel.nixosModules.default ];

    programs.umbriel = {
      enable = true;
      package = self.packages.${pkgs.stdenv.hostPlatform.system}.umbriel;
    };

    environment.systemPackages = with pkgs; [
      ghostty
      kitty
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

