{
  flake.modules.nixos.android = { pkgs, ... }: {

    environment.systemPackages = [
      pkgs.android-tools
    ];
  };

}
