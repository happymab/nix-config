{ self, ... }: {

  flake.modules.nixos.umbrielVm = { ... }: {

    imports = with self.modules.nixos; [
      baseVm
      # noctaliaGreeter
      sddm
      sessionTools
      kde
      umbriel
      noctalia
    ];

  };
}
