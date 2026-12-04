{ snowball }:

# :::::::::::: #
with snowball;
with lambdas;
with primitives;
# :::::::::::: #

{
  # :::::::::::: #
  imports = with ( pathfind relative );
    [ boot development ];
  # :::::::::::: #
}