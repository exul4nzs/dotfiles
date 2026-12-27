{ ... }: {
  flake.nixosModules.applications = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
    	kicad
	octaveFull
	obsidian
    ];
  };
}
