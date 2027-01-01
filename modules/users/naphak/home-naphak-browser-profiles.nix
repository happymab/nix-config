{ self, inputs, ... }: {

  flake.modules.homeManager.naphakBrowserProfiles = { pkgs, ... }: {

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
          icon = "${self}/assets/icons/helium_blue.svg";
          class = "helium.standard";
        }
        {
          name = "helium-inner-glow";
          desktopName = "Helium - Inner Glow";
          icon = "${self}/assets/icons/helium_pink.svg";
          class = "helium.inner.glow";
        }
        {
          name = "helium-google";
          desktopName = "Helium - Google";
          icon = "${self}/assets/icons/helium_yellow.svg";
          class = "helium.google";
        }
        {
          name = "helium-proton";
          desktopName = "Helium - Proton";
          icon = "${self}/assets/icons/helium_purple.svg";
          class = "helium.proton";
        }
      ];
    };
  };
}
