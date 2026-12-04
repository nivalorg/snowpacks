{
  config,
  pkgs,
  lib,
  ...
}:

{
  options.devShell = {
    python.enable = lib.mkOption {
      type = lib.types.bool;
      default = false;
    };

    finalDerivation = lib.mkOption {
      type = lib.types.package;
      internal = true;
      readOnly = true;
    };
  };

  config.devShell.finalDerivation = pkgs.mkShell {
    packages = lib.optionals
      config.devShell.python.enable
      ( with pkgs; [ python3Minimal ] );
    variables = { PYTHONDONTWRITEBYTECODE = "1"; };
  };
}
