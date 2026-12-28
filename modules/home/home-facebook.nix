{ self, inputs, ... }: {
  flake.modules.homeManager.facebook = { ... }: {

    # home-manager
    # programs.helium-webapps = {
    programs.webapps = {
      enable = true;
      extraFlags = [ "--enable-features=WebRTCPipeWireCapturer" ];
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
