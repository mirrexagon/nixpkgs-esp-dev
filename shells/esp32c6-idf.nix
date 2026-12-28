{
  pkgs ? import <nixpkgs> {
    overlays = [ (import ../overlay.nix) ];

    # The Python library ecdsa is marked as insecure, but we need it for esptool.
    # See https://github.com/mirrexagon/nixpkgs-esp-dev/issues/109
    config.permittedInsecurePackages = [
      pkgs.python3Packages.ecdsa.version
    ];
  },
}:

builtins.warn
  "[DEPRECATION WARNING] Chip specific shell will be removed starting ESP-IDF 6.0. Use esp-idf-full instead."

  pkgs.mkShell
  {
    name = "esp-idf-esp32c6-shell";

    buildInputs = with pkgs; [
      esp-idf-esp32c6
    ];
  }
