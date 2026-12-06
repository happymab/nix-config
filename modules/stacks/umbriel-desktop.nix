{ self, ... }: {

  flake.modules.nixos.umbrielDesktop = { ... }: {

    imports = with self.modules.nixos; [
      baseSystem
      noctaliaGreeter
      sessionTools
      kde
      umbriel
      noctalia
    ];

  };
}
