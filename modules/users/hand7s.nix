{
  den,
  lib,
  ...
}: {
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
      "hand7s" = {host, ...}: {
        users = {
          extraGroups = [
            "i2c"
          ];
        };

        includes =
          (
            with den.aspects; [
              direnv
              fastfetch
              git
              gitui
              iamb
              tidemail
              face
              basalt
            ]
          )
          ++ lib.optionals (
            host.desktop or false
          ) (
            with den.aspects; [
              amoret
              freesmlauncher
              ghostty
              kanshi
              librewolf
              mpv
              noctalia
              retroarch
              spicetify
              xdg
              pi-agent
              lisgd
            ]
          );
      };
    };
  };
}
