{
  inputs,
  self,
  ...
}: {
  perSystem = {pkgs, ...}: {
    packages.noctalia = inputs.wrapper-modules.wrappers.noctalia.wrap {
      inherit pkgs;
      package = inputs.noctalia.packages.${pkgs.stdenv.hostPlatform.system}.default;

      # Required so Noctalia v5 finds `qs` when launching the QML overlay
      extraPackages = [pkgs.quickshell];

      # Optional: if you later load settings.toml via `builtins.fromTOML`,
      # you can also declare `plugins.enabled = [ "yngwe/wallpaperCarousel" ];` inside it.
    };

    packages.luciole = inputs.luciole.packages.${pkgs.stdenv.hostPlatform.system}.default;
  };

  flake.modules.nixos.noctalia = {pkgs, ...}: {
    environment.systemPackages = [
      self.packages.${pkgs.stdenv.hostPlatform.system}.noctalia
      self.packages.${pkgs.stdenv.hostPlatform.system}.luciole
    ];

    # Symlinks the pinned repo to ~/.local/share/noctalia/plugins/wallpaperCarousel
    systemd.user.tmpfiles.rules = [
      "L+ %h/.local/share/noctalia/plugins/wallpaperCarousel - - - - ${inputs.wallpaper-carousel}"
    ];
  };
}
