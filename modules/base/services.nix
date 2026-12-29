{
  flake.modules.nixos.services = { ... }: {

    # Enable touchpad support (enabled by default
    # and not required in most desktopManagers).
    services.libinput.enable = true;

    services.gvfs.enable = true;
  };
}
