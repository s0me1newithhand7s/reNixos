{den, ...}: {
  den = {
    aspects = {
      "retroarch" = {
        hjem = {
          pkgs,
          lib,
          ...
        }: {
          packages = [
            (
              pkgs.retroarch.withCores (
                cores:
                  with cores; [
                    mgba
                    dolphin
                  ]
              )
            )
          ];

          xdg = {
            config = {
              files = {
                "retroarch/retroarch.cfg" = {
                  text =
                    lib.generators.toKeyValue {
                      mkKeyValue = lib.generators.mkKeyValueDefault {
                        mkValueString = v: ''"${toString v}"'';
                      } " = ";
                    } {
                      menu_driver = "ozone";
                      menu_show_advanced_settings = true;
                      video_driver = "vulkan";
                      video_vsync = true;
                      video_fullscreen = true;
                      libretro_directory = "~/.config/lib/libretro";
                    };
                };
              };
            };
          };
        };
      };
    };
  };
}
