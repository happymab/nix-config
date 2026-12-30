{ self, inputs, ... }: {
  flake.modules.homeManager.whatsapp = { ... }: {

    # home-manager
    programs.webapps = {
      enable = true;
      apps = [
        {
          name = "whatsapp";
          desktopName = "WhatsApp";
          url = "https://web.whatsapp.com";
          icon = "${self}/assets/icons/whatsapp.svg";
        }
      ];
    };
  };

}
