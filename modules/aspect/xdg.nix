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

        maid = {
          pkgs,
          lib,
          ...
        }: {
          packages = with pkgs; [
            xdg-terminal-exec
            xdg-utils
          ];

          file = {
            xdg_config = {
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
                source = (pkgs.formats.ini {}).generate "portals.conf" {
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
}
