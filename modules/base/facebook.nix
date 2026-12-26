{ self, inputs, ... }: {
  flake.modules.nixos.facebook = { ... }: {

    # Import webapps module
    imports = [ self.modules.nixos.webapps ];

    # Import Home-Manager module for Facebook (defined below)
    home-manager.sharedModules = [
      self.modules.homeManager.facebook
    ];

  };

  # ========== Home-Manager module for Facebook ==========
  flake.modules.homeManager.facebook = { pkgs, ... }: {

    home.packages = [
      (pkgs.nix-webapps-lib.mkChromiumApp {
        appName = "facebook";
        categories = [
          "Network"
        ];
        desktopName = "Facebook";
        icon = "${self}/assets/icons/facebook.svg";
        url = "https://facebook.com";
        class = "chrome-facebook.microsoft.com__-Default";
      })
    ];

  };

}
