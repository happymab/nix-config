{ self, ... }: {

  flake.modules.nixos.socialApps = { ... }: {

    # Import nixos modules
    imports = with self.modules.nixos; [
      facebook
    ];

  };
}
