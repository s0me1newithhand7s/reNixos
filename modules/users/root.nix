{den, ...}: {
  den = {
    users = {
      "root" = {
        excludes =
          (
            with den.batteries; [
              define-user
            ]
          )
          ++ (
            with den.aspects; [
              spicetify
              xdg
            ]
          );
      };
    };

    aspects = {
      "root" = {
        users = {
          pkgs,
          lib,
          ...
        }: {
          hashedPassword = "!";
          shell = "${lib.getExe' pkgs.shadow "nologin"}";
        };
      };
    };
  };
}
