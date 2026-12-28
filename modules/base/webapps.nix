{ self, inputs, ... }:

let
  # One module body, exposed for both module systems.
  mkWebapps =
    { isHome }:
    {
      config,
      lib,
      pkgs,
      ...
    }:

    let
      cfg = config.programs.webapps;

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
            default = "chromium";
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
          class = "chrome-${lib.escapeShellArg name}__-Default";
          launcher = pkgs.writeShellScriptBin name ''
            exec ${lib.getExe cfg.package} \
              --app=${lib.escapeShellArg app.url} \
              --user-data-dir="${app.dataDir}/${name}" \
              --class=${class} \
              ${lib.escapeShellArgs (cfg.extraFlags ++ app.extraFlags)} \
              "$@"
          '';
          desktop = pkgs.makeDesktopItem {
            name = "webapp-${name}";
            desktopName = app.desktopName;
            comment = app.desktopName;
            exec = "${launcher}/bin/${name}";
            icon = if builtins.isPath app.icon then toString app.icon else app.icon;
            categories = app.categories;
            startupWMClass = class;
            terminal = false;
          };
        in
        pkgs.symlinkJoin {
          name = "webapp-${name}";
          paths = [
            launcher
            desktop
          ];
        };

      installed = map mkWebapp cfg.apps;
    in

    {
      options.programs.webapps = {
        enable = lib.mkEnableOption "Chromium-based desktop web apps";

        package = lib.mkOption {
          type = lib.types.package;
          default = pkgs.ungoogled-chromium;
          defaultText = lib.literalExpression "pkgs.ungoogled-chromium";
          description = "Chromium package to wrap.";
        };

        extraFlags = lib.mkOption {
          type = lib.types.listOf lib.types.str;
          default = [ ];
          description = "Flags added to every web app launcher.";
        };

        dataDir = lib.mkOption {
          type = lib.types.str;
          default = "\${XDG_DATA_HOME:-$HOME/.local/share}/webapps";
          description = "Base directory for per-app Chromium profiles.";
        };

        apps = lib.mkOption {
          type = lib.types.listOf (lib.types.submodule appModule);
          default = [ ];
        };
      };

      config = lib.mkMerge [

        (lib.mkIf (cfg.enable && cfg.apps != [ ]) (
          if isHome then { home.packages = installed; } else { environment.systemPackages = installed; }
        ))

        # Neede to add --ozone-platform-hint=auto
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
  flake.modules.nixos.webapps = mkWebapps { isHome = false; };
  flake.modules.homeManager.webapps = mkWebapps { isHome = true; };
}
