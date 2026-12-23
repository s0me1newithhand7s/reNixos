{den, ...}: {
  den = {
    aspects = {
      "mpv" = {
        maid = {pkgs, ...}: {
          packages = with pkgs; [
            mpv
          ];

          file = {
            xdg_config = {
              "mpv/mpv.conf" = {
                text = ''
                  hwdec=vaapi
                  vo=gpu-next
                  scale=ewa_lanczos
                  gpu-context=wayland
                  target-colorspace-hint=yes

                  [bitperfect]
                  ao=alsa
                  audio-device=alsa/front:CARD=DAC,DEV=0
                  audio-exclusive=yes
                  audio-channels=stereo

                  [video-shared]
                  profile=high-quality
                  ao=pipewire
                  audio-exclusive=false
                '';
              };
            };
          };
        };
      };
    };
  };
}
