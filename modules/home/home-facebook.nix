{ self, inputs, ... }: {
  flake.modules.homeManager.facebook = { pkgs, ... }: {

    # home-manager
    imports = [ self.modules.homeManager.HeliumWebapps ];
    programs.helium-webapps = {
      enable = true;
      extraFlags = [ "--enable-features=WebRTCPipeWireCapturer" ];
      apps = [
        {
          name = "facebook";
          desktopName = "Facebook";
          url = "https://facebook.com";
          icon = "${self}/assets/icons/facebook.svg";
        }
      ];
    };

    #    home.packages = [
    #      (pkgs.nix-webapps-lib.mkChromiumApp {
    #        appName = "facebook";
    #        categories = [
    #          "Network"
    #        ];
    #        desktopName = "Facebook";
    #        icon = "${self}/assets/icons/facebook.svg";
    #        url = "https://facebook.com";
    #        class = "chrome-facebook.microsoft.com__-Default";
    #      })
    #    ];

  };

}
