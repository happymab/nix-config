{ self, inputs, ... }: {
  flake.modules.nixos.winboat = { pkgs, ... }: {

    imports = [
      # Import the docker module
      self.modules.nixos.docker
    ];

    # Install winboat
    environment.systemPackages = with pkgs; [
      winboat
    ];

    # IMPORTANT
    # Add the user to the docker group to allow running docker commands
    # without sudo and for tool integration (e.g. devcontainers)
    # Example: users.users.<username>.extraGroups = [ "docker" ];

  };
}
