{ self, inputs, ... }:

let
  # One module body, exposed for both module systems.
  mkHeliumWebapps =
    { isHome }:
    {
      config,
      lib,
      pkgs,
      ...
    }:

    let
      cfg = config.programs.helium-webapps;

      appModule = { config, ... }: {
        options = {
          name = lib.mkOption {
            type = lib.types.nonEmptyStr;
            description = "Launcher name; also the WM_CLASS / Wayland app_id.";
          };
          url = lib.mkOption {
            type = lib.types.str;
            description = "URL opened with --app.";
          };
          desktopName = lib.mkOption {
            type = lib.types.str;
            default = config.name;
            description = "Name shown in launchers / window titles.";
          };
          icon = lib.mkOption {
            type = lib.types.either lib.types.str lib.types.path;
            default = "helium";
            description = "Icon theme name, or path to an image file.";
          };
          categories = lib.mkOption {
            type = lib.types.listOf lib.types.str;
            default = [ "Network" ];
          };
          extraFlags = lib.mkOption {
            type = lib.types.listOf lib.types.str;
            default = [ ];
            description = "Additional flags for this app only.";
          };
          dataDir = lib.mkOption {
            type = lib.types.str;
            default = cfg.dataDir;
            description = "Base directory; this app's profile is `<dataDir>/<name>`.";
          };
        };
      };

      mkWebapp =
        app:
        let
          name = app.name;
          launcher = pkgs.writeShellScriptBin name ''
            exec ${lib.getExe cfg.package} \
              --app=${lib.escapeShellArg app.url} \
              --user-data-dir="${app.dataDir}/${name}" \
              --class=${lib.escapeShellArg name} \
              ${lib.escapeShellArgs (cfg.extraFlags ++ app.extraFlags)} \
              "$@"
          '';
          desktop = pkgs.makeDesktopItem {
            name = "helium-webapp-${name}";
            desktopName = app.desktopName;
            comment = app.desktopName;
            exec = "${launcher}/bin/${name}";
            icon = if builtins.isPath app.icon then toString app.icon else app.icon;
            categories = app.categories;
            startupWMClass = name;
            terminal = false;
          };
        in
        pkgs.symlinkJoin {
          name = "helium-webapp-${name}";
          paths = [
            launcher
            desktop
          ];
        };

      installed = map mkWebapp cfg.apps;
    in

    {
      options.programs.helium-webapps = {
        enable = lib.mkEnableOption "Helium-based desktop web apps";

        package = lib.mkOption {
          type = lib.types.package;
          default = pkgs.helium;
          defaultText = lib.literalExpression "pkgs.helium";
          description = "Helium package to wrap (needs the overlay from this module).";
        };

        extraFlags = lib.mkOption {
          type = lib.types.listOf lib.types.str;
          default = [ ];
          description = "Flags added to every web app launcher.";
        };

        dataDir = lib.mkOption {
          type = lib.types.str;
          # ''${ is Nix escaping for a literal ${: the shell expands it at
          # runtime, so the path stays per-user without an xdg option.
          default = "\${XDG_DATA_HOME:-$HOME/.local/share}/helium-webapps";
          description = "Base directory for per-app Chromium profiles.";
        };

        apps = lib.mkOption {
          type = lib.types.listOf (lib.types.submodule appModule);
          default = [ ];
        };
      };

      config = lib.mkMerge [
        # Overlay belongs on the NixOS side only: with
        # home-manager.useGlobalPkgs the HM instance shares the NixOS pkgs,
        # so it sees pkgs.helium from there and must not add its own overlay.
        # Unconditional on cfg.enable — `pkgs.helium` is forced eagerly by
        # the HM instance (e.g. man-db's manpath), even with no apps defined.
        (lib.mkIf (!isHome) {
          nixpkgs.overlays = [ inputs.helium-flake.overlays.default ];
        })

        (lib.mkIf (cfg.enable && cfg.apps != [ ]) (
          if isHome then { home.packages = installed; } else { environment.systemPackages = installed; }
        ))

        # The flake's helium wrapper only adds --ozone-platform-hint=auto
        # when this is set.
        (lib.optionalAttrs isHome {
          home.sessionVariables.NIXOS_OZONE_WL = "1";
        })
        (lib.optionalAttrs (!isHome) {
          environment.sessionVariables.NIXOS_OZONE_WL = "1";
        })
      ];
    };

in
{
  flake.modules.nixos.HeliumWebapps = mkHeliumWebapps { isHome = false; };
  flake.modules.homeManager.HeliumWebapps = mkHeliumWebapps { isHome = true; };
}
