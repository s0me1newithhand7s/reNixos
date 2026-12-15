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
      };
    };

    aspects = {
      "hand7s" = {
        nixos = {
          users = {
            # FIXME: use age 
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
          direnv
          fastfetch
          freesmlauncher
          ghostty
          git
          gitui
          gtk
          iamb
          kanshi
          librewolf
          mpv
          noctalia
          tidemail
          retroarch
          spicetify
          xdg
        ];
      };
    };
  };
}
