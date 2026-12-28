{ self, inputs, ... }: {
  flake.modules.homeManager.protonWebapps = { ... }: {

    # home-manager
    # programs.helium-webapps = {
    programs.webapps = {
      enable = true;
      extraFlags = [ "--enable-features=WebRTCPipeWireCapturer" ];
      apps = [
        {
          name = "mail.proton.me";
          desktopName = "Proton Mail";
          url = "https://mail.proton.me/";
          icon = "${self}/assets/icons/proton-mail.svg";
        }
        {
          name = "calendar.proton.me";
          desktopName = "Proton Calendar";
          url = "https://calendar.proton.me/";
          icon = "${self}/assets/icons/proton-calendar.svg";
        }
        {
          name = "drive.proton.me";
          desktopName = "Proton Drive";
          url = "https://drive.proton.me/";
          icon = "${self}/assets/icons/proton-drive.svg";
        }
        {
          name = "meet.proton.me";
          desktopName = "Proton Meet";
          url = "https://meet.proton.me/";
          icon = "${self}/assets/icons/proton-meet.svg";
        }
        {
          name = "lumo.proton.me";
          desktopName = "Proton Lumo";
          url = "https://lumo.proton.me/";
          icon = "${self}/assets/icons/proton-lumo.svg";
        }
      ];
    };
  };

}
