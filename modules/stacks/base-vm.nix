{ self, inputs, ... }: {

  flake.modules.nixos.baseVm = { ... }: {

    imports = [
      # Default home-manager module
      inputs.home-manager.nixosModules.default

      # Packages from stable channel
      self.modules.nixos.stablePkgs

      # Overlays
      self.modules.nixos.overlays

      # Base modules
      self.modules.nixos.nixConfig
      self.modules.nixos.networking
      self.modules.nixos.security
      self.modules.nixos.btrfsFilesystem
      self.modules.nixos.shell
      self.modules.nixos.audio
      self.modules.nixos.locale
      self.modules.nixos.services
      self.modules.nixos.basePackages
      self.modules.nixos.flatpak
      self.modules.nixos.heliumWebapps
    ];
  };

}
