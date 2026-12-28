{ self, inputs, ... }: {

  flake.modules.nixos.baseSystem = { ... }: {

    imports = [
      # Default home-manager module
      inputs.home-manager.nixosModules.default

      # Packages from stable channel
      self.modules.nixos.stablePkgs

      # Base modules
      self.modules.nixos.nixConfig
      self.modules.nixos.networking
      self.modules.nixos.bluetooth
      self.modules.nixos.security
      self.modules.nixos.btrfsFilesystem
      self.modules.nixos.zram
      self.modules.nixos.firmware
      self.modules.nixos.shell
      self.modules.nixos.audio
      self.modules.nixos.input
      self.modules.nixos.locale
      self.modules.nixos.basePackages
      self.modules.nixos.flatpak
      self.modules.nixos.heliumWebapps
    ];

    # Common overlays
    nixpkgs.overlays = [

      # Temporary: proton-vpn from commit 2fbe668
      (
        final: prev:
        let
          pinned = import inputs.nixpkgs-pin {
            system = prev.stdenv.hostPlatform.system;
            config = prev.config;
          };
        in
        {
          proton-vpn = pinned.proton-vpn;
          devenv = pinned.devenv;
        }
      )
    ];

  };

}
