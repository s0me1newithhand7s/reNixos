{den, ...}: {
  den = {
    aspects = {
      "nushell" = {
        maid = {
          pkgs,
          lib,
          ...
        }: {
          packages = with pkgs; [
            nushell
          ];

          file = {
            xdg_config = {
              "nushell/env.nu" = {
                text = ''
                  $env.EDITOR = "hx"
                  $env.config.buffer_editor = "hx"
                '';
              };

              "nushell/config.nu" = {
                text = ''
                  $env.config = ($env.config | merge {
                    show_banner: false
                    edit_mode: "helix"
                    cursor_shape: {
                      helix_insert: "line"
                      helix_normal: "block"
                      helix_select: "block"
                    }
                    hooks: {
                      command_not_found: (source ${pkgs.nix-index}/etc/profile.d/command-not-found.nu)
                    }
                    completions: {
                      external: {
                        enable: true
                        max_results: 200
                      }
                    }
                  })

                  if $nu.is-interactive {
                    let sys_host = (sys host)
                    let c_lbl = (ansi light_green)
                    let c_val = (ansi light_gray)
                    let c_time = (ansi light_red)
                    let c_b = (ansi light_magenta)

                    let layers = [
                      { bunny: ' (\ (\ '   label: 'user@host' value: $"($c_val)($env.USER)@($sys_host.hostname)" }
                      { bunny: ' (=.=) '   label: 'os'        value: $"($c_val)($sys_host.name) ($sys_host.os_version)" }
                      { bunny: ' (")_(") ' label: 'arch'      value: $"($c_val)($nu.os-info.arch) ($nu.os-info.name)" }
                      { bunny: '   ✿   '   label: 'krnl'      value: $"($c_val)($sys_host.kernel_version)" }
                      { bunny: '   ✧   '   label: 'uptime'    value: $"($c_time)($sys_host.uptime)" }
                    ]

                    let fetch = ($layers | each {|row|
                      let padded_bunny = ($row.bunny | fill -w 7)
                      let padded_label = ($row.label | fill -w 10)
                      $"($c_b)($padded_bunny) | ($c_lbl)($padded_label) | ($row.value)"
                    })

                    print ""
                    print ($fetch | table --index false)
                    print ""
                  }

                  def fish-run [cmd: string] {
                    ^${lib.getExe pkgs.fish} -c $cmd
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
