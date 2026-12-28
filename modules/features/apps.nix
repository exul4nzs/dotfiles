{inputs, ...}: {
  flake.nixosModules.applications = {pkgs, ...}: {
    environment.systemPackages = with pkgs; [
      kicad
      octaveFull
      obsidian
      inputs.zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.default
    ];
  };
}
