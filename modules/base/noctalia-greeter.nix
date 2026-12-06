{
  flake.modules.nixos.noctaliaGreeter = { ... }: {
    services.displayManager.noctalia-greeter = {
      enable = true;
      settings = {
        cursor.size = 24;
        keyboard.layout = "us";
        # session.default = "plasma"; # optional: preselect the Plasma Wayland session
      };
      # cursorTheme = { package = pkgs.bibata-cursors; name = "Bibata-Modern-Ice"; }; # optional
    };

    # greetd's PAM service — replaces the sddm/login kwallet hook
    security.pam.services.greetd.kwallet.enable = true;

  };
}
