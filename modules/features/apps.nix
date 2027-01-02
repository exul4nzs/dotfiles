{inputs, ...}: {
  flake.nixosModules.applications = {pkgs, ...}: let
    zenPkg = inputs.zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.default;
    zenClean = pkgs.symlinkJoin {
      name = "zen-browser-clean";
      paths = [zenPkg];
      postBuild = ''
        rm -f $out/share/applications/zen-beta.desktop
        cp ${zenPkg}/share/applications/zen-beta.desktop $out/share/applications/zen-beta.desktop
        sed -i 's/^Name=Zen Browser (Beta)/Name=Zen Browser/' $out/share/applications/zen-beta.desktop
      '';
    };
  in {
    environment.systemPackages = with pkgs; [
      kicad
      octaveFull
      obsidian
      zenClean
      solidcraft
      vscode
      docker
      mpvpaper
      yt-dlp
    ];
  };
}
