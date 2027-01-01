{ self, inputs, ... }: {

  # Home configuration flake using home-manager
  flake.modules.homeManager.homeNaphak =
    {
      pkgs,
      ...
    }:
    {

      imports = [
        self.modules.homeManager.stablePkgs
        self.modules.homeManager.naphakBrowserProfiles
        self.modules.homeManager.commonWebapps
        inputs.helium-flake.homeModules.default
      ];

      # Set user/directory options
      home.username = "naphak";
      home.homeDirectory = "/home/naphak";

      # Packages installed in the user's home profile
      home.packages = with pkgs; [

        # Proton
        proton-vpn
        proton-pass
        proton-authenticator
        protonmail-desktop

        # Utilities
        restic-browser

        # Miscellaneous
        cowsay
      ];

      # Helium Browser
      programs.helium = {
        enable = true;
        policies = {
          "BrowserSignin" = 0;
          "PasswordManagerEnabled" = false;
          "SyncDisabled" = true;
          "SpellcheckEnabled" = true;
          "SpellcheckLanguage" = [ "en-US" ];
        };
      };

      fonts.fontconfig.enable = true;

      # These files end up as symlinks in $HOME
      home.file = {

        # Global justfile
        ".config/just/justfile".source = "${self}/config/just/justfile";

      };

      xdg.dataFile = {
        # Install custom fonts
        "fonts".source = "${self}/assets/fonts";

        # Copy wallpapers
        "wallpapers".source = "${self}/assets/wallpapers";
      };

    };
}
