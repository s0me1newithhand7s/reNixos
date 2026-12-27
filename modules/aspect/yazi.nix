{inputs, ...}: {
  den = {
    aspects = {
      "yazi" = {
        maid = {
          pkgs,
          lib,
          ...
        }: {
          packages = [
            inputs."yazi".packages.${pkgs.stdenv.hostPlatform.system}."default"
          ];

          file = {
            xdg_config =
              {
                "nushell/autoload/yazi.nu" = {
                  text = ''
                    def --env yz [...args] {
                      let tmp = (mktemp -t "yazi-cwd.XXXXXX")
                      ${lib.getExe inputs."yazi".packages.${pkgs.stdenv.hostPlatform.system}.default} ...$args --cwd-file $tmp
                      let cwd = (open $tmp)
                      if $cwd != "" and $cwd != $env.PWD and ($cwd | path exists) {
                        cd $cwd
                      }
                      rm -fp $tmp
                    }
                  '';
                };

                "yazi/init.lua" = {
                  text = ''
                    require("full-border"):setup({ set = ui.Border(ui.Border.ROUNDED) })
                    require("starship"):setup()
                    require("git"):setup()
                    require("relative-motions"):setup({ show_numbers = "relative_absolute", show_motion = true })
                  '';
                };

                "yazi/plugins/tv.yazi" = {
                  source = inputs."tv-yazi";
                };

                "yazi/keymap.toml" = {
                  source = (pkgs.formats.toml {}).generate "yazi-keymap.toml" {
                    mgr = {
                      prepend_keymap = [
                        {
                          on = "R";
                          run = "plugin rsync";
                          desc = "Copy files using rsync";
                        }

                        {
                          on = [
                            "c"
                            "m"
                          ];

                          run = "plugin chmod";
                          desc = "Chmod on selected files";
                        }

                        {
                          on = "Z";
                          run = "plugin tv";
                          desc = "Jump to a file/directory via television";
                        }

                        {
                          on = [
                            "<Space>"
                            "f"
                          ];
                          run = "plugin tv";
                          desc = "File picker via television";
                        }

                        {
                          on = "l";
                          run = "plugin smart-enter";
                          desc = "Enter child directory, or open file";
                        }

                        {
                          on = "C";
                          run = "plugin ouch";
                          desc = "Compress selected files with ouch";
                        }

                        {
                          on = "f";
                          run = "plugin jump-to-char";
                          desc = "Jump to char";
                        }

                        {
                          on = "F";
                          run = "plugin smart-filter";
                          desc = "Smart filter";
                        }

                        {
                          on = "p";
                          run = "plugin smart-paste";
                          desc = "Paste into hovered dir or cwd";
                        }

                        {
                          on = "M";
                          run = "plugin mount";
                          desc = "Open mount manager";
                        }

                        {
                          on = "T";
                          run = "plugin toggle-pane max-preview";
                          desc = "Maximize/restore preview";
                        }

                        {
                          on = [
                            "g"
                            "c"
                          ];

                          run = "plugin vcs-files";
                          desc = "Show changed Git files";
                        }

                        {
                          on = "<C-d>";
                          run = ''shell '${lib.getExe pkgs.ripdrag} -a -x %s' --confirm'';
                          desc = "Drag and drop to GUI";
                        }

                        {
                          on = "%";
                          run = "toggle_all --state=on";
                          desc = "Select all files";
                        }

                        {
                          on = ",";
                          run = "escape --select";
                          desc = "Clear selection";
                        }

                        {
                          on = [
                            "g"
                            "e"
                          ];

                          run = "arrow bot";
                          desc = "Go to bottom";
                        }

                        {
                          on = [
                            "g"
                            "h"
                          ];

                          run = "leave";
                          desc = "Go to parent dir";
                        }

                        {
                          on = [
                            "g"
                            "l"
                          ];

                          run = "plugin smart-enter";
                          desc = "Enter child dir or open";
                        }

                        {
                          on = [
                            "g"
                            "s"
                          ];

                          run = "arrow top";
                          desc = "Go to top";
                        }

                        {
                          on = [
                            "<Space>"
                            "f"
                          ];

                          run = "plugin tv";
                          desc = "File picker via television";
                        }

                        {
                          on = [
                            "<Space>"
                            "s"
                          ];

                          run = "search --via=rg";
                          desc = "Search file contents via ripgrep";
                        }

                        {
                          on = [
                            "<Space>"
                            "y"
                          ];

                          run = [
                            "copy path"
                          ];

                          desc = "Copy path to clipboard";
                        }

                        {
                          on = "U";
                          run = "unyank";
                          desc = "Cancel yank/cut status";
                        }
                      ];
                    };
                  };
                };

                "yazi/yazi.toml" = {
                  source = (pkgs.formats.toml {}).generate "yazi.toml" {
                    mgr = {
                      sort_by = "natural";
                      sort_sensitive = true;
                      sort_reverse = false;
                      sort_translit = true;
                      linemode = "size";
                      show_hidden = true;
                      show_symlink = true;
                    };

                    flavor = {
                      use = "noctalia";
                    };

                    preview = {
                      tab_size = 4;
                      image_filter = "catmull-rom";
                      image_quality = 75;
                    };

                    input = {
                      cursor_blink = true;
                    };

                    opener = {
                      play = [
                        {
                          run = "${lib.getExe pkgs.mpv} %s";
                          block = true;
                          for = "unix";
                        }
                      ];

                      view = [
                        {
                          run = "ms %s";
                          block = true;
                          for = "unix";
                        }
                      ];

                      edit = [
                        {
                          run = "ms %s";
                          block = true;
                          for = "unix";
                        }
                      ];

                      doc = [
                        {
                          run = "${lib.getExe pkgs.tdf} %s";
                          block = true;
                          for = "unix";
                        }
                      ];

                      hex = [
                        {
                          run = "${lib.getExe pkgs.hexyl} %s";
                        }
                      ];

                      exfil = [
                        {
                          run = "${lib.getExe pkgs.ouch} d %s";
                          block = true;
                          for = "unix";
                        }
                      ];

                      book = [
                        {
                          run = "${lib.getExe pkgs.epr} %s";
                          block = true;
                          for = "unix";
                        }
                      ];

                      dir = [
                        {
                          run = "${lib.getExe pkgs.broot} %s";
                          block = true;
                          for = "unix";
                        }
                      ];

                      open = [
                        {
                          run = ''${lib.getExe' pkgs.xdg-utils "xdg-open"} %s'';
                          orphan = true;
                          for = "unix";
                        }
                      ];
                    };

                    open = {
                      rules = [
                        {
                          mime = "video/*";
                          use = [
                            "play"
                            "open"
                          ];
                        }

                        {
                          mime = "audio/*";
                          use = [
                            "play"
                            "open"
                          ];
                        }

                        {
                          mime = "application/epub+zip";
                          use = [
                            "book"
                            "edit"
                          ];
                        }

                        {
                          mime = "application/pdf";
                          use = [
                            "doc"
                            "open"
                          ];
                        }

                        {
                          mime = "application/{octet-stream,x-executable,x-sharedlib,x-pie-executable}";
                          use = [
                            "hex"
                            "open"
                          ];
                        }

                        {
                          mime = "application/vnd.*";
                          use = [
                            "open"
                            "edit"
                          ];
                        }

                        {
                          mime = "font/*";
                          use = [
                            "open"
                            "edit"
                          ];
                        }

                        {
                          mime = "application/{zip,rar,7z*,tar*,x-tar,x-bzip*,x-gzip,x-xz}";
                          use = [
                            "exfil"
                            "open"
                          ];
                        }

                        {
                          mime = "inode/empty";
                          use = [
                            "edit"
                            "open"
                          ];
                        }

                        {
                          mime = "text/";
                          use = [
                            "edit"
                            "open"
                          ];
                        }

                        {
                          mime = "";
                          use = [
                            "dir"
                            "edit"
                            "open"
                          ];
                        }
                      ];
                    };

                    plugin = {
                      prepend_fetchers = [
                        {
                          id = "git";
                          url = "";
                          run = "git";
                          group = "git";
                        }

                        {
                          id = "git";
                          url = "/";
                          run = "git";
                          group = "git";
                        }
                      ];

                      prepend_previewers = [
                        {
                          mime = "application/{zip,tar,bzip2,7z,rar,xz,zstd,java-archive}";
                          run = "ouch --show-file-icons";
                        }

                        {
                          url = ".md";
                          run = ''piper -- CLICOLOR_FORCE=1 ${lib.getExe pkgs.glow} -w=$w -s=dark "$1"'';
                        }

                        {
                          url = ".{csv,tsv,json,parquet}";
                          run = "duckdb";
                        }

                        {
                          url = ".sqlite3";
                          run = ''piper -- ${lib.getExe pkgs.sqlite} "$1" ".schema"'';
                        }

                        {
                          mime = "application/{octet-stream,x-executable,x-sharedlib,x-pie-executable}";
                          run = ''piper -- ${lib.getExe pkgs.hexyl} --border=none --color=always "$1"'';
                        }

                        {
                          url = ".docx";
                          run = ''piper -- ${lib.getExe pkgs.python3Packages.docx2txt} "$1" -'';
                        }

                        {
                          mime = "{audio,video,image}/*";
                          run = "mediainfo";
                        }
                      ];
                    };
                  };
                };
              }
              // builtins.listToAttrs (
                map (
                  name:
                    lib.nameValuePair "yazi/plugins/${name}.yazi" {
                      source = pkgs.yaziPlugins.${name};
                    }
                ) [
                  "starship"
                  "rsync"
                  "git"
                  "chmod"
                  "full-border"
                  "ouch"
                  "piper"
                  "smart-enter"
                  "jump-to-char"
                  "relative-motions"
                  "smart-filter"
                  "smart-paste"
                  "mount"
                  "toggle-pane"
                  "vcs-files"
                  "mediainfo"
                  "duckdb"
                ]
              );
          };
        };
      };
    };
  };

  flake-file = {
    inputs = {
      "yazi" = {
        type = "github";
        owner = "sxyazi";
        repo = "yazi";
      };

      "tv-yazi" = {
        type = "github";
        owner = "cap153";
        repo = "tv.yazi";
        flake = false;
      };
    };
  };
}
