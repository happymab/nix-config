{
  flake.modules.nixos.noctaliaGreeter = { pkgs, lib, ... }: {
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

    # Packages for kwallet integration
    environment.systemPackages = with pkgs.kdePackages; [
      ksshaskpass # Unlock ssh keys
      kwallet-pam # PAM manager
      kdialog # Show dialog boxes
    ];

    environment.variables = {
      SSH_ASKPASS = lib.mkForce "/run/current-system/sw/bin/ksshaskpass";
      SSH_ASKPASS_REQUIRE = lib.mkDefault "prefer";
    };
  };
}
