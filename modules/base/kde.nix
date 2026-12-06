{
  flake.modules.nixos.kde = { pkgs, lib, ... }: {

    # Enable KDE Plasma
    services.desktopManager.plasma6.enable = true;

    # Enable KDE-specific services and features
    programs.kdeconnect.enable = true;
    programs.partition-manager.enable = true;

  };
}
