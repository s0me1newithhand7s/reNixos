{den, ...}: {
  den = {
    aspects = {
      "chromium" = {
        hjem = {pkgs, ...}: {
          packages = with pkgs; [
            (
              ungoogled-chromium.override {
                enableWideVine = true;
                commandLineArgs = [
                  "--ozone-platform-hint=auto"
                  "--enable-wayland-ime"
                  "--ignore-gpu-blocklist"
                  "--enable-zero-copy"
                  "--enable-features=AcceleratedVideoEncoder,VaapiVideoDecoder,VaapiIgnoreDriverChecks,UseMultiPlaneFormatForHardwareVideo,TouchpadOverscrollHistoryNavigation"
                  "--hide-crashed-bubble"
                  "--popups-to-tabs"
                ];
              }
            )
          ];
        };
      };
    };
  };
}
