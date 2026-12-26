{ self, inputs, ... }: {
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
