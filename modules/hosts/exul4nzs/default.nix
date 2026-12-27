{ inputs, self, ... }: {
  flake.nixosConfigurations.exul4nzs = inputs.nixpkgs.lib.nixosSystem {
    system = "x86_64-linux";
    modules = [ self.nixosModules.exul4nzsConfiguration ];
  };
}

