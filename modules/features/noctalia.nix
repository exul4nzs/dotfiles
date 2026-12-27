{ inputs, self, ... }: {
  perSystem = { pkgs, ... }: {
    packages.noctalia = inputs.wrapper-modules.wrappers.noctalia.wrap {
      inherit pkgs;
      package = inputs.noctalia.packages.${pkgs.stdenv.hostPlatform.system}.default;
      # Export settings later with `noctalia config export > settings.toml` and load via:
      # settings = builtins.fromTOML (builtins.readFile ./settings.toml);
    };

    packages.luciole = inputs.luciole.packages.${pkgs.stdenv.hostPlatform.system}.default;
  };
}

