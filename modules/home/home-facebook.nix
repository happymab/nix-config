{ self, inputs, ... }: {
  flake.modules.homeManager.facebook = { ... }: {

    # home-manager
    programs.webapps = {
      enable = true;
      apps = [
        {
          name = "facebook.com";
          desktopName = "Facebook";
          url = "https://facebook.com";
          icon = "${self}/assets/icons/facebook.svg";
        }
      ];
    };
  };

}
