let
  # :::::::::::: #
  libreaires.librepacks = builtins.fetchGit
    { url = "https://github.com/libreaires/librepacks"; ref = "main" };
  nivalorg.snowball = builtins.fetchGit
    { url = "https://github.com/nivalorg/snowball"; ref = "main" };
  # :::::::::::: #

  # :::::::::::: #
  snowball = import ( nivalorg.snowball );
  native = import ( libreaires.librepacks );
  # :::::::::::: #
in
  # :::::::::::: #
  with snowball.lambdas;
  with snowball.primitives;
  # :::::::::::: #
let
  # :::::::::::: #
  snowpacks = get "filters"
    { inherit snowball; };
  # :::::::::::: #
in

# :::::::::::: #
merge native snowpacks
# :::::::::::: #