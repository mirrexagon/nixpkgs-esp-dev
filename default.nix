{
  pkgs ? import <nixpkgs> {
    config.permittedInsecurePackages = [
      pkgs.python3Packages.ecdsa.name
    ];
  },
}:
let
  overlay = import ./overlay.nix;
  extendedPkgs = pkgs.extend overlay;
in
# Returns only the keys produced by overlay.nix, evaluated against extendedPkgs,
# and strips pythonPackagesExtensions so only actual derivations are exposed.
removeAttrs
  (builtins.intersectAttrs (overlay extendedPkgs pkgs) extendedPkgs)
  [ "pythonPackagesExtensions" ]
