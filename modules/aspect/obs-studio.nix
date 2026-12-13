{den, ...}: {
  den = {
    aspects = {
      "obs-studio" = {
        hjem = {pkgs, ...}: {
          packages = [
            (
              pkgs.wrapOBS {
                plugins = with pkgs.obs-studio-plugins; [
                  wlrobs
                  waveform
                  obs-vkcapture
                  obs-pipewire-audio-capture
                ];
              }
            )
          ];
        };
      };
    };
  };
}
