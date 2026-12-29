{ self, inputs, ... }:

let
  # One module body, exposed for both module systems.
  mkBrowserProfiles =
    { isHome }:
    {
      config,
      lib,
      pkgs,
      ...
    }:

    let
      cfg = config.programs.browserProfiles;

      # lowercased, WM_CLASS-safe fragment: "Venture Wise" -> "venture-wise"
      classPart =
        s:
        lib.concatStrings (
          map (
            c:
            if lib.hasInfix c "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789" then
              lib.toLower c
            else
              "-"
          ) (lib.stringToCharacters s)
        );

      browser = if cfg.exec != null then cfg.exec else lib.getExe cfg.package;

      profileModule = { config, ... }: {
        options = {
          name = lib.mkOption {
            type = lib.types.nonEmptyStr;
            description = "Profile label shown in menus and window titles.";
          };
          desktopName = lib.mkOption {
            type = lib.types.str;
            default = "${config.name}";
            description = "Name shown in launchers.";
          };
          class = lib.mkOption {
            type = lib.types.nonEmptyStr;
            default = "${lib.getName cfg.package}.${classPart config.name}";
            defaultText = lib.literalExpression ''
              "${lib.getName cfg.package}.${classPart config.name}"
            '';
            description = ''
              WM_CLASS / Wayland app_id. Also the desktop file ID and the
              directory name of the browser root. Must be unique per profile.
            '';
          };
          icon = lib.mkOption {
            type = lib.types.either lib.types.str lib.types.path;
            default = "web-browser";
            description = "Icon theme name, or path/store path to an image file.";
          };
          dir = lib.mkOption {
            type = lib.types.nonEmptyStr;
            default = classPart config.name;
            description = ''
              Subdirectory of `dataDir` holding this profile's browser root.
              Independent of `class`, so renaming the class does not orphan data.
            '';
          };
          profileDirectory = lib.mkOption {
            type = lib.types.str;
            default = "Default";
            description = ''
              Chromium `--profile-directory` inside the private root. Keep the
              default unless you are migrating an existing non-Default profile.
            '';
          };
          categories = lib.mkOption {
            type = lib.types.listOf lib.types.str;
            default = [
              "Network"
              "WebBrowser"
            ];
          };
          extraFlags = lib.mkOption {
            type = lib.types.listOf lib.types.str;
            default = [ ];
            description = "Additional flags for this profile only.";
          };
        };
      };

      mkProfile =
        profile:
        let
          root = "${cfg.dataDir}/${profile.dir}";
          launcher = pkgs.writeShellScriptBin profile.class ''
            exec ${browser} \
              --user-data-dir="${root}" \
              --profile-directory=${lib.escapeShellArg profile.profileDirectory} \
              --class=${lib.escapeShellArg profile.class} \
              ${lib.escapeShellArgs (cfg.extraFlags ++ profile.extraFlags)} \
              "$@"
          '';
          desktop = pkgs.makeDesktopItem {
            # file ID == app_id, so KDE matches window -> launcher by identity
            name = profile.class;
            desktopName = profile.desktopName;
            comment = "${profile.desktopName} Browser Profile";
            exec = "${launcher}/bin/${profile.class}";
            icon = toString profile.icon;
            categories = profile.categories;
            startupWMClass = profile.class;
            terminal = false;
          };
        in
        pkgs.symlinkJoin {
          name = "browser-profile-${profile.class}";
          paths = [
            launcher
            desktop
          ];
        };

      installed = map mkProfile cfg.profiles;
    in

    {
      options.programs.browserProfiles = {
        enable = lib.mkEnableOption "per-profile Chromium-based browser launchers";

        package = lib.mkOption {
          type = lib.types.package;
          default = pkgs.ungoogled-chromium;
          defaultText = lib.literalExpression "pkgs.ungoogled-chromium";
          description = "Chromium-family browser to wrap.";
        };

        exec = lib.mkOption {
          type = lib.types.nullOr lib.types.str;
          default = null;
          description = ''
            Command to invoke instead of `lib.getExe package`. Set this when the
            browser is wrapped or `meta.mainProgram` is missing.
          '';
        };

        extraFlags = lib.mkOption {
          type = lib.types.listOf lib.types.str;
          default = [ ];
          description = "Flags added to every profile launcher.";
        };

        dataDir = lib.mkOption {
          type = lib.types.str;
          default = "\${XDG_DATA_HOME:-$HOME/.local/share}/browser-profiles";
          description = "Base directory; each profile root is `<dataDir>/<dir>`.";
        };

        profiles = lib.mkOption {
          type = lib.types.listOf (lib.types.submodule profileModule);
          default = [ ];
          example = lib.literalExpression ''
            [
              { name = "Standard"; class = "brave.origin.standard"; }
              { name = "Banking";  class = "brave.origin.banking"; icon = ./bank.png; }
            ]
          '';
          description = "Profiles to create launchers for.";
        };
      };

      config = lib.mkMerge [
        (lib.mkIf (cfg.enable && cfg.profiles != [ ]) (
          if isHome then { home.packages = installed; } else { environment.systemPackages = installed; }
        ))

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
  flake.modules.nixos.browserProfiles = mkBrowserProfiles { isHome = false; };
  flake.modules.homeManager.browserProfiles = mkBrowserProfiles { isHome = true; };
}
