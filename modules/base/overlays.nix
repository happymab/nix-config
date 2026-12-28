{ self, inputs, ... }: {

  flake.modules.nixos.overlays = { ... }: {

    # Common overlays
    nixpkgs.overlays = [

      # Temporary: proton-vpn and devenv from master branch
      (
        final: prev:
        let
          masterPkgs = import inputs.nixpkgs-master {
            system = prev.stdenv.hostPlatform.system;
            config = prev.config;
          };
        in
        {
          proton-vpn = masterPkgs.proton-vpn;
          devenv = masterPkgs.devenv;
        }
      )
    ];

  };

}
