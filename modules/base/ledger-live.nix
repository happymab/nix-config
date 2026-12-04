{ self, ... }: {
  flake.modules.nixos.ledgerLive = { ... }: {

    # Import Home-Manager module for Ledger Live (defined below)
    home-manager.sharedModules = [
      self.modules.homeManager.ledgerLive
    ];

    # UDEV rules for ledger hardware wallets
    hardware.ledger.enable = false;

  };

  # ========== Home-Manager module for Ledger Live ==========
  flake.modules.homeManager.ledgerLive = { pkgs, ... }: {

    # Install Ledger Live application
    home.packages = [
      pkgs.ledger-live-desktop
    ];
  };
}
