{inputs, ...}: {
  flake.nixosModules.skwd-wall = {pkgs, ...}: {
    imports = [
      inputs.skwd-wall.nixosModules.default
    ];

    services.skwd-deck = {
      enable = true;
      # Optional: include Steam Client Workshop support without steamcmd
      extraPackages = [
        inputs.skwd-wall.packages.${pkgs.stdenv.hostPlatform.system}.skwd-deck-steamworks
        pkgs.yt-dlp
        pkgs.ffmpeg
      ];
    };
  };
}
