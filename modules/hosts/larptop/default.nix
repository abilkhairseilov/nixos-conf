{self, inputs, ...}:

{
  flake.nixosConfigurations.larptop = inputs.nixpkgs.lib.nixosSystem {
    modules = [
      self.nixosModules.larptopConfiguration     
    ];   
  };

}
