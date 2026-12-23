{den, ...}: {
  den = {
    aspects = {
      "snapper" = {
        nixos = {
          host,
          lib,
          ...
        }: {
          services = {
            snapper = {
              snapshotInterval = "daily";
              cleanupInterval = "daily";
              persistentTimer = true;
              snapshotRootOnBoot = false;

              configs = let
                baseConfig = {
                  ALLOW_GROUPS = [
                    "wheel"
                  ];

                  NUMBER_LIMIT = "2-4";
                  NUMBER_LIMIT_IMPORTANT = "2-4";
                  TIMELINE_CREATE = true;
                  TIMELINE_CLEANUP = true;
                  TIMELINE_LIMIT_HOURLY = 4;
                  TIMELINE_LIMIT_DAILY = 0;
                  TIMELINE_LIMIT_WEEKLY = 0;
                  TIMELINE_LIMIT_MONTHLY = 0;
                  TIMELINE_LIMIT_YEARLY = 0;
                };
              in
                {
                  "persist" =
                    baseConfig
                    // {
                      SUBVOLUME = "/persist";
                    };
                }
                // lib.optionalAttrs (
                  (
                    host.desktop or false
                  )
                  == true
                ) {
                  "home" =
                    baseConfig
                    // {
                      SUBVOLUME = "/home";
                    };
                };
            };
          };
        };
      };
    };
  };
}
