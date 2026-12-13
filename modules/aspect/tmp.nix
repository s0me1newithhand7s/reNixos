{den, ...}: {
  den = {
    aspects = {
      "tmp" = {
        nixos = {
          boot = {
            tmp = {
              useTmpfs = true;
              tmpfsSize = "80%";
              tmpfsHugeMemoryPages = "within_size";
            };
          };
        };
      };
    };
  };
}
