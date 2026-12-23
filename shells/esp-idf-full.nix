{
  pkgs ? import <nixpkgs> {
    overlays = [ (import ../overlay.nix) ];

    # The Python library ecdsa is marked as insecure, but we need it for esptool.
    # See https://github.com/mirrexagon/nixpkgs-esp-dev/issues/109
    config.permittedInsecurePackages = [
      "python3.14-ecdsa-0.19.2"
    ];
  },
}:

pkgs.mkShell {
  name = "esp-idf-full-shell";

  buildInputs = with pkgs; [
    esp-idf-full
  ];
}
