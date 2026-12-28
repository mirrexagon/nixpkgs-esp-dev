{
  pkgs ? import <nixpkgs> {
    overlays = [ (import ../overlay.nix) ];

    # The Python library ecdsa is marked as insecure, but we need it for esptool.
    # See https://github.com/mirrexagon/nixpkgs-esp-dev/issues/109
    config.permittedInsecurePackages = [
      pkgs.python3Packages.ecdsa.name
    ];
  },
}:

pkgs.mkShell {
  name = "esp-idf-full-shell";

  buildInputs = with pkgs; [
    esp-idf-full
  ];
}
