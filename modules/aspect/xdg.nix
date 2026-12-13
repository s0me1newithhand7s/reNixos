{den, ...}: {
  den = {
    aspects = {
      "xdg" = {
        nixos = {pkgs, ...}: {
          xdg = {
            portal = {
              enable = true;
              extraPortals = with pkgs; [
                xdg-desktop-portal-gtk
                xdg-desktop-portal-gnome
                xdg-desktop-portal-termfilechooser
              ];
            };
          };
        };

        hjem = {
          pkgs,
          lib,
          ...
        }: {
          packages = with pkgs; [
            xdg-terminal-exec
            xdg-utils
          ];

          xdg = {
            config = {
              files = {
                "xdg-terminals.list" = {
                  text = ''
                    com.mitchellh.ghostty.desktop
                  '';
                };

                "xdg-desktop-portal-termfilechooser/config" = {
                  text = ''
                    [filechooser]
                    cmd=${pkgs.xdg-desktop-portal-termfilechooser}/share/xdg-desktop-portal-termfilechooser/yazi-wrapper.sh
                    default_dir=$HOME
                    env=TERMCMD='${lib.getExe pkgs.ghostty} --title=yazi-picker -e'
                    open_mode=suggested
                    save_mode=last
                  '';
                };

                "xdg-desktop-portal/portals.conf" = {
                  generator = (pkgs.formats.ini {}).generate "portals.conf";
                  value = {
                    preferred = {
                      default = "gtk";
                      "org.freedesktop.impl.portal.FileChooser" = "termfilechooser";
                    };
                  };
                };
              };
            };
          };
        };
      };
    };
  };
}
