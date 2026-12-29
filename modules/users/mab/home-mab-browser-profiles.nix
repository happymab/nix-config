{ self, inputs, ... }: {

  flake.modules.homeManager.mabBrowserProfiles = { pkgs, ... }: {

    imports = [
      self.modules.homeManager.browserProfiles
    ];

    programs.browserProfiles = {
      enable = true;
      package = pkgs.helium;
      profiles = [
        {
          name = "helium-standard";
          desktopName = "Helium - Standard";
          icon = "${self}/assets/icons/helium_blue.png";
          class = "helium.standard";
        }
        {
          name = "helium-development";
          desktopName = "Helium - Development";
          icon = "${self}/assets/icons/helium_pink.png";
          class = "helium.development";
        }
        {
          name = "helium-investing";
          desktopName = "Helium - Investing";
          icon = "${self}/assets/icons/helium_green.png";
          class = "helium.investing";
        }
        {
          name = "helium-banking";
          desktopName = "Helium - Banking";
          icon = "${self}/assets/icons/helium_red.png";
          class = "helium.banking";
        }
        {
          name = "helium-venture-wise";
          desktopName = "Helium - Venture Wise";
          icon = "${self}/assets/icons/helium_yellow.png";
          class = "helium.venture.wise";
        }
        {
          name = "helium-crypto";
          desktopName = "Helium - Crypto";
          icon = "${self}/assets/icons/helium_orange.png";
          class = "helium.crypto";
        }
        {
          name = "helium-proton";
          desktopName = "Helium - Proton";
          icon = "${self}/assets/icons/helium_purple.png";
          class = "helium.proton";
        }
      ];
    };
  };
}
