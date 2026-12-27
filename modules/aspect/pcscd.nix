_: {
  den = {
    aspects = {
      "pcscd" = {
        nixos = _: {
          services = {
            pcscd = {
              enable = true;
            };
          };
        };
      };
    };
  };
}
