{ self, inputs, ... }: {

  # User configuration flake
  flake.modules.nixos.userNaphak = { pkgs, ... }: {

    users.users."naphak" = {
      isNormalUser = true;
      shell = pkgs.zsh; # define shell
      initialHashedPassword = "$y$j9T$mqXVyJk/jjF75FmL.6UsV0$N5QecXnSDe94jr9Fxh5NFjMmNSF9a63O5LZb8b9v1l0";

      # Add user to groups
      extraGroups = [
        "networkmanager"
        "wheel"
        "video"
        "render"
      ];
    };

    home-manager = {
      useGlobalPkgs = true;
      useUserPackages = true;
      backupFileExtension = "backup";

      # Pass allowUnfree to home-manager
      extraSpecialArgs = {
        inherit inputs;
        inherit (pkgs.config) allowUnfree allowUnfreePredicate;
      };

      users.naphak = self.modules.homeManager.homeNaphak;
    };

  };
}
