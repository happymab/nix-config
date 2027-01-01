{ self, inputs, ... }: {

  flake.modules.homeManager.commonWebapps = { pkgs, ... }: {

    imports = [
      self.modules.homeManager.webapps
      self.modules.homeManager.facebook
      self.modules.homeManager.whatsapp
      self.modules.homeManager.protonWebapps
    ];

    # Webapps
    programs.webapps = {
      enable = true;
      package = pkgs.helium;
      extraFlags = [ "--enable-features=WebRTCPipeWireCapturer" ];
      apps = [
      ];
    };

  };
}
