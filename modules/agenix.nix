{inputs, ...}: {
  imports = [
    inputs."agenix-rekey".flakeModule
  ];

  perSystem = {pkgs, ...}: {
    agenix-rekey = {
      agePackage = pkgs.rage;
    };
  };

  flake-file = {
    inputs = {
      "agenix" = {
        type = "github";
        owner = "yaxitech";
        repo = "ragenix";
      };

      "agenix-rekey" = {
        type = "github";
        owner = "oddlama";
        repo = "agenix-rekey";
      };
    };
  };

}
