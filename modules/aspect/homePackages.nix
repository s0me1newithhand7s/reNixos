{den, ...}: {
  den = {
    aspects = {
      "homePackages" = {
        maid = {
          pkgs,
          host,
          lib,
          ...
        }: {
          packages = with pkgs;
            [
              bat
              bottom
              dua
              dust
              fd
              hyperfine
              procs
              ripgrep
              sd
              television
              xh
            ]
            ++ lib.optionals (
              host.desktop or false
            ) [
              (
                anki.withAddons [
                  ankiAddons.anki-connect
                ]
              )

              bubblewrap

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

              dconf
              deploy-rs

              (
                discord-ptb.override {
                  withVencord = true;
                }
              )

              (
                discord.override {
                  withVencord = true;
                }
              )

              mangohud
              monero-cli
              nixos-anywhere
              legendary-gl
              lgogdownloader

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

              proton-pass
              umu-launcher
              twitch-tui
              trippy
              wiremix
            ];
        };
      };
    };
  };
}
