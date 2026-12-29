{
  flake.modules.nixos.services = { ... }: {

    # Enable touchpad support (not required in most desktopManagers).
    services.libinput.enable = true;

    # Enable GVfs for trash bin in file managers and on desktops
    services.gvfs.enable = true;
  };
}
