{inputs, ...}: {
  den = {
    aspects = {
      "pi-agent" = {
        maid = {pkgs, ...}: {
          packages = [
            inputs."llm-agents".packages.${pkgs.stdenv.hostPlatform.system}.pi
          ];

          file = {
            home = {
              "pi/agent/settings.json" = {
                source = (pkgs.formats.json {}).generate "settings.json" {
                  defaultProvider = "opencode-go";
                  defaultModel = "kimi-3.2-flash";
                  defaultThinkingLevel = "medium";
                  enabledModels = [
                    "opencode-go/*"
                    "opencode/*"
                  ];
                };
              };
            };
          };
        };
      };
    };
  };

  flake-file = {
    inputs = {
      "llm-agents" = {
        type = "github";
        owner = "numtide";
        repo = "llm-agents.nix";
      };
    };
  };
}
