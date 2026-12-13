{den, ...}: {
  den = {
    users = {
      "root" = {
        excludes = with den.batteries; [
          define-user
        ];

        aspects = {
          "root" = {
            nixos = {pkgs, ...}: {
              users = {
                hashedPassword = "!";
                shell = "${pkgs.shadow}/bin/nologin";
              };
            };
          };
        };
      };
    };
  };
}
