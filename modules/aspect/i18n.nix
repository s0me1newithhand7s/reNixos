{den, ...}: {
  den = {
    aspects = {
      "i18n" = {
        nixos = {
          config,
          lib,
          ...
        }: {
          i18n = {
            extraLocales = [
              "ru_RU.UTF-8/UTF-8"
            ];

            extraLocaleSettings =
              lib.genAttrs [
                "LC_COLLATE"
                "LC_CTYPE"
                "LC_MESSAGES"
                "LC_MONETARY"
                "LC_NUMERIC"
                "LC_TIME"
                "LC_ADDRESS"
                "LC_IDENTIFICATION"
                "LC_MEASUREMENT"
                "LC_NAME"
                "LC_PAPER"
                "LC_TELEPHONE"
              ] (
                _name:
                  config.i18n.defaultLocale
              );
          };
        };
      };
    };
  };
}
