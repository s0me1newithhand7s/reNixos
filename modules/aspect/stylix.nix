{
  inputs,
  den,
  ...
}: {
  den = {
    aspects = {
      "stylix" = {
        nixos = {pkgs, ...}: {
          imports = [
            inputs."stylix".nixosModules."stylix"
          ];

          stylix = {
            enable = true;
            autoEnable = true;
            polarity = "dark";
            image = "../../dist/wallpaper.png";
            cursor = {
              name = "Bibata-Modern-Amber";
              package = pkgs.bibata-cursors;
              size = 20;
            };

            fonts = {
              sizes = {
                applications = 12;
                desktop = 10;
                popups = 10;
                terminal = 12;
              };

              monospace = {
                package = pkgs.nerd-fonts.googlesanscode;
                name = "GoogleSansCode Nerd Font";
              };

              sansSerif = {
                package = pkgs.nerd-fonts.roboto-mono;
                name = "RobotoMono Nerd Font";
              };

              serif = {
                package = pkgs.nerd-fonts.tinos;
                name = "Tinos Nerd Font";
              };

              emoji = {
                package = pkgs.noto-fonts-color-emoji;
                name = "Noto Color Emoji";
              };
            };

            base16Scheme = {
              scheme = "base16-tokyo-night-storm";
              author = "Michaël Ball";
              name = "Tokyo Night Storm";
              base00 = "#24283b";
              base01 = "#16161e";
              base02 = "#343a52";
              base03 = "#444b6a";
              base04 = "#787c99";
              base05 = "#a9b1d6";
              base06 = "#cbccd1";
              base07 = "#d5d6db";
              base08 = "#c0caf5";
              base09 = "#a9b1d6";
              base0A = "#0db9d7";
              base0B = "#9ece6a";
              base0C = "#b4f9f8";
              base0D = "#2ac3de";
              base0E = "#bb9af7";
              base0F = "#f7768e";
            };
          };
        };
      };
    };
  };

  flake-file = {
    inputs = {
      "stylix" = {
        type = "github";
        owner = "nix-community";
        repo = "stylix";
      };
    };
  };
}
