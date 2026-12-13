{den, ...}: {
  den = {
    aspects = {
      "starship" = {
        hjem = {
          pkgs,
          lib,
          ...
        }: {
          packages = with pkgs; [
            starship
          ];

          xdg = {
            config = {
              files = {
                "starship.toml" = {
                  generator = (pkgs.formats.toml {}).generate "starship.toml";
                  value = {
                    add_newline = true;
                    scan_timeout = 30;

                    format = ''
                      [╭──╼](bold blue) $username at $hostname on $os$jobs
                      [┆](bold blue) $directory$all
                      [╰─](bold blue)[>](bold blue) '';

                    right_format = "$cmd_duration ($status) & ($character) at ❗$time";

                    character = {
                      success_symbol = "🟢";
                      error_symbol = "🔴";
                      vimcmd_symbol = "🟡";
                    };

                    os = {
                      format = "[($name $codename$version$edition $symbol )]($style)";
                      style = "bold blue";
                      disabled = false;
                    };

                    hostname = {
                      ssh_only = false;
                      format = "[$hostname]($style)";
                      style = "bold red";
                      disabled = false;
                    };

                    username = {
                      show_always = true;
                      disabled = false;
                      format = "[$user]($style)";
                      style_user = "bold green";
                    };

                    jobs = {
                      symbol = "";
                      style = "bold yellow";
                      number_threshold = 1;
                      format = " [\\[$number bg\\]]($style)";
                    };

                    status = {
                      disabled = false;
                      format = "[$symbol( $maybe_int)( \\($common_meaning$signal_name\\))]($style)";
                      pipestatus = false;
                      symbol = "✗";
                      success_symbol = "[✓](bold green)";
                      not_executable_symbol = "⃠🚫";
                      not_found_symbol = "🔍";
                      sigint_symbol = "[🛑](bold red)";
                      signal_symbol = "[⚡](bold yellow)";
                    };

                    time = {
                      disabled = false;
                      format = " [$time]($style)";
                      time_format = "%H:%M";
                      utc_time_offset = "local";
                      style = "bright-blue";
                    };

                    cmd_duration = {
                      disabled = false;
                      min_time = 250;
                      show_milliseconds = false;
                      show_notifications = false;
                      format = "was [$duration](bold green)";
                    };

                    package = {
                      format = "is [📦 $version](bold 208) ";
                    };

                    rust = {
                      format = "via [⚙️ $version](red bold) ";
                    };

                    kubernetes = {
                      disabled = false;
                    };

                    memory_usage = {
                      disabled = true;
                    };

                    localip = {
                      disabled = true;
                    };

                    nix_shell = {
                      disabled = true;
                    };

                    shlvl = {
                      disabled = true;
                    };

                    sudo = {
                      disabled = true;
                    };

                    line_break = {
                      disabled = true;
                    };
                  };
                };

                "nushell/autoload/starship.nu" = {
                  source = pkgs.runCommand "starship-nu-init" {} ''
                    ${lib.getExe pkgs.starship} init nu > $out
                  '';
                };
              };
            };
          };
        };
      };
    };
  };
}
