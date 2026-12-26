{ self, inputs, ... }: {

  flake.modules.nixos.webapps = { ... }: {

    # Apply overlay for nix-webapps
    nixpkgs.overlays = [
      inputs.nix-webapps.overlays.lib
    ];

  };
}
