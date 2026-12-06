{
  flake.modules.nixos.sessionTools = { pkgs, lib, ... }: {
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
