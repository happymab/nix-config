{ self, inputs, ... }: {
  flake.modules.nixos.noctaliaGreeter = { ... }: {
    services.displayManager.noctalia-greeter = {
      enable = true;
      settings = {
        cursor.size = 24;
        keyboard.layout = "us";
        appearance.wallpaper = {
          path = "/etc/noctalia-greeter/wallpaper.jpg";
          fill_mode = "crop"; # center | crop | fit | stretch | repeat | span
          # blur = 0.0;         # 0.0 (off, default) – 1.0
          # tint = 0.0;         # tints with the active scheme's surface color
        };
        # session.default = "umbriel"; # optional: preselect the Umbriel Wayland session
      };
      # cursorTheme = { package = pkgs.bibata-cursors; name = "Bibata-Modern-Ice"; }; # optional
    };

    # greetd's PAM service — replaces the sddm/login kwallet hook
    security.pam.services.greetd.kwallet.enable = true;

    # copy wallpaper to nix-store
    environment.etc."noctalia-greeter/wallpaper.jpg".source = "${self}/assets/wallpapers/1293861.jpg";

  };
}
