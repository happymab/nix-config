{
  pkgs,
  lib,
  config,
  ...
}:

{
  # --- Environment Variables ---
  env = {
    NIX_CONFIG = ''
      experimental-features = nix-command flakes
      extra-substituters = https://cache.nixos.org
    '';
    HOME_MANAGER_BACKUP_DIR = "~/backup";
  };

  # --- Core Packages ---
  packages = with pkgs; [
    # Nix Tooling
    nix
    deadnix # Dead code removal
    statix # Linting
    nixfmt-rfc-style # Formatter
    # nixpkgs-fmt           # Alternative formatter
    # alejandra             # Alternative formatter

    # Language servers
    nil # Nix language server
    nixd # Alternative/experimental Nix LSP

    # Utilities
    jq # Parse JSON from nix commands
  ];

}
