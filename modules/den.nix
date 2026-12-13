{
  inputs,
  den,
  ...
}: {
  imports = [
    inputs.den.flakeModule
  ];

  den = {
    default = {
      includes = with den.batteries; [
        flake-scope
        inputs'
        self'
      ];
    };
  };
}
