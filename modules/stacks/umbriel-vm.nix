{ self, ... }: {

  flake.modules.nixos.umbrielVm = { ... }: {

    imports = with self.modules.nixos; [
      baseVm
      noctaliaGreeter
      kde
      umbriel
      noctalia
    ];

  };
}
