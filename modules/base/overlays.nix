{ self, inputs, ... }: {

  flake.modules.nixos.overlays = { ... }: {

    # Common overlays
    nixpkgs.overlays = [
      inputs.helium-flake.overlays.default

    ];

  };

}
