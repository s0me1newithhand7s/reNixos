{den,...}: {
  den = {
    aspects = {
      "throne" = {
        nixos = {
          programs = {
            throne = {
              enable = true;
              tunMode = {
                enable = true;
                setuid = true;
              };
            };
          };
        };
      };
    };
  };
}
