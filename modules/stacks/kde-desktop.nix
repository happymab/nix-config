{ self, ... }: {

  flake.modules.nixos.kdeDesktop = { ... }: {

    imports = with self.modules.nixos; [
      baseSystem
      sddm
      sessionTools
      kde
    ];

  };
}
