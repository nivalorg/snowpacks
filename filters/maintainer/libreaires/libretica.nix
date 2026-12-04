{
  config,
  lib,
  pkgs
}:

{
  fonts.packages = with pkgs; [
    ( stdenvNoCC.mkDerivation {
      pname = "librefonts";
      version = "a0.0.1";

      src = pkgs.fetchFromGitHub {
        owner = "libreaires";
        repo = "librebones";
        rev = "main";
        # sha256 = "sha256...";
      };

      installPhase = ''
        mkdir -p $out/share/fonts/truetype
        find . -name "*.ttf" -exec cp { } $out/share/fonts/truetype/ \;
      '';
    } )
  ];
}