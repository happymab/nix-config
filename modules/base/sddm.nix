{
  flake.modules.nixos.sddm = { ... }: {
    services.xserver = {
      enable = false;
      xkb = {
        layout = "us";
        variant = "";
      };
    };

    services.displayManager.sddm = {
      enable = true;
      wayland.enable = true;
    };

    # Enable KWallet PAM module (for other sessions like Niri or Umbriel)
    security.pam.services.login.kwallet = {
      enable = true; # sddm's stack includes `login`
      # forceRun = true;                    # only needed if you also login on a TTY and run start-umbriel
    };
  };
}
