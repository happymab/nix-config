{ self, ... }: {

  flake.modules.nixos.umbrielVm = { ... }: {

    imports = with self.modules.nixos; [
      baseVm
      noctaliaGreeter
      sessionTools
      kde
      umbriel
      noctalia
    ];

  };
}
