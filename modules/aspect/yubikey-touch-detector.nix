_: {
  den = {
    aspects = {
      "yubikey-touch-detector" = {
        nixos = {
          programs = {
            yubikey-touch-detector = {
              enable = true;
              libnotify = true;
              unixSocket = true;
            };
          };
        };
      };
    };
  };
}
