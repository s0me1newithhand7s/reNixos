{den, ...}: {
  den = {
    aspects = {
      "librewolf" = {
        hjem = {pkgs, ...}: {
          environment = {
            sessionVariables = {
              MOZ_ENABLE_WAYLAND = "1";
            };
          };

          packages = with pkgs; [
            (
              librewolf.override {
                extraPrefs = ''
                  pref("media.gmp-widevinecdm.visible", true);
                  pref("media.gmp-widevinecdm.enabled", true);
                  pref("media.eme.enabled", true);
                  pref("media.ffmpeg.vaapi.enabled", true);
                  pref("media.hardware-video-decoding.force-enabled", true);
                  pref("gfx.webrender.all", true);
                  pref("widget.swipe.whole-page-pixel-size", 200);
                  pref("browser.gesture.swipe.left", "Browser:BackOrBackDuplicate");
                  pref("browser.gesture.swipe.right", "Browser:ForwardOrForwardDuplicate");
                  pref("browser.sessionstore.resume_from_crash", false);
                  pref("browser.link.open_newwindow", 3);
                  pref("browser.link.open_newwindow.restriction", 0);
                  pref("sidebar.revamp", true);
                  pref("sidebar.verticalTabs", true);
                  pref("sidebar.position_start", true);
                  pref("sidebar.visibility", "always-show");
                  pref("sidebar.main.tools", "");
                '';
              }
            )
          ];
        };
      };
    };
  };
}
