{den, ...}: {
  den = {
    users = {
      "hand7s" = {
        includes = with den.batteries; [
          define-user
          primary-user
          (
            user-shell "nushell"
          )
        ];

        aspects = {
          "hand7s" = {
            nixos = {
              users = {
                password = "pass";
                extraGroups = [
                  "i2c"
                ];
              };
            };
          };

          "hand7s@ada" = {
            includes = with den.aspects; [
              amoret
              anki-bin
              bubblewrap
              chatterino7
              chromium
              dconf
              deploy-rs
              direnv
              discord
              discord-ptb
              fastfetch
              freesmlauncher
              ghostty
              git
              gitui
              gtk
              heroic
              iamb
              kanshi
              librewolf
              mangohud
              monero-cli
              monero-gui
              mpv
              nixos-anywhere
              noctalia
              obs-studio
              parsec-bin
              proton-pass
              pwvucontrol
              qbittorrent
              retroarch
              spicetify
              tetrio-desktop
              thunderbird
              trippy
              xdg
            ];
          };
        };
      };
    };
  };
}
