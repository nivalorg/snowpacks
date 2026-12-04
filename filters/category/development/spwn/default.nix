# from @in-a-dil-emma at spwn's github
# only change was the fetchTarball for the package source
{
  lib,
  rustPlatform,
  pkg-config,
  openssl,
}:

let
  fetch = builtins.fetchGit {
    url = "https://github.com/Spu7Nix/SPWN-language";
    ref = "refs/heads/master";
  };
in

rustPlatform.buildRustPackage {
  pname = "spwn";
  version = "0.8";

  src = fetch;

  nativeBuildInputs = [
    pkg-config
  ];

  buildInputs = [
    openssl
  ];

  cargoLock = {
    lockFile = "${fetch}/Cargo.lock";
  };
  
  cargoBuildFlags = [ "-p" "spwn" ];
  doCheck = false;

  postInstall = ''
    cp -r ${fetch}/libraries $out/bin/libraries
  '';

  meta = with lib; {
    description = "A language for Geometry Dash triggers";
    license = licenses.mit;
    mainProgram = "spwn";
  };
}
