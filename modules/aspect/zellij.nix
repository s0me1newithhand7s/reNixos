{den, ...}: {
  den = {
    aspects = {
      "zellij" = {
        maid = {pkgs, ...}: {
          packages = with pkgs; [
            zellij
          ];

          file = {
            xdg_config = {
              "zellij/config.kdl" = {
                text = ''
                  pane_frame_style "full"
                  theme "noctalia"


                  ui {
                      pane_frames {
                          rounded_corners true
                          hide_session_name false
                      }
                  }
                '';
              };

              "zellij/layouts/git.kdl" = {
                text = ''
                  layout {
                      pane split_direction="vertical" {
                          pane size="30%" split_direction="horizontal" {
                              pane size="50%" command="gitui" {
                                  name "gitui"
                              }
                              pane size="50%" { }
                          }
                          pane size="70%" command="yazi" {
                              name "yazi"
                          }
                      }
                  }
                '';
              };
            };
          };
        };
      };
    };
  };
}
