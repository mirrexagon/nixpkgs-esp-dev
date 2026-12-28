final: prev: let
  py-pkgs = [
    "czespressif"
    "esp-coredump"
    "esp-idf-diag"
    "esp-idf-kconfig"
    "esp-idf-monitor"
    "esp-idf-nvs-partition-gen"
    "esp-idf-panic-decoder"
    "esp-idf-sbom"
    "esp-idf-size"
    "esp-riscv-trace"
    "esptool"
    "freertos_gdb"
    "idf-component-manager"
    "idf-drivers-gdb"
    "just-bin"
    "pyclang"
  ];

  esp-idf-full = final.callPackage ./pkgs/esp-idf { };

  esp-idf-xtensa = esp-idf-full.override {
    toolsToInclude = [
      "xtensa-esp-elf"
      "esp32ulp-elf"
      "openocd-esp32"
      "xtensa-esp-elf-gdb"
      "esp-rom-elfs"
    ];
  };

  esp-idf-riscv = esp-idf-full.override {
    toolsToInclude = [
      "riscv32-esp-elf"
      "openocd-esp32"
      "riscv32-esp-elf-gdb"
      "esp-rom-elfs"
    ];
  };

  mkDeprecatedAlias = arch: name: alias: {
    "${name}" = builtins.warn ''
        [DEPRECATION WARNING] `${name}` is deprecated and will be removed starting with ESP-IDF 6.0.
        Please use `esp-idf-full` or `esp-idf-${arch}` instead.

        More information here : https://github.com/mirrexagon/nixpkgs-esp-dev/issues/91
      '' alias;
  };

  deprecatedAlias = builtins.foldl' (acc: pair: acc // (mkDeprecatedAlias pair.arch pair.name pair.alias)) {} [
    { name = "esp-idf-esp32"; alias = esp-idf-xtensa; arch = "xtensa"; }
    { name = "esp-idf-esp32s2"; alias = esp-idf-xtensa; arch = "xtensa"; }
    { name = "esp-idf-esp32s3"; alias = esp-idf-xtensa; arch = "xtensa"; }
    { name = "esp-idf-esp32s31"; alias = esp-idf-riscv;  arch = "riscv"; }
    { name = "esp-idf-esp32c2"; alias = esp-idf-riscv;  arch = "riscv"; }
    { name = "esp-idf-esp32c3"; alias = esp-idf-riscv;  arch = "riscv"; }
    { name = "esp-idf-esp32c6"; alias = esp-idf-riscv;  arch = "riscv"; }
    { name = "esp-idf-esp32h2"; alias = esp-idf-riscv;  arch = "riscv"; }
    { name = "esp-idf-esp32p4"; alias = esp-idf-riscv;  arch = "riscv"; }
  ];
in deprecatedAlias // {
  inherit esp-idf-full esp-idf-xtensa esp-idf-riscv;
  pythonPackagesExtensions = (prev.pythonPackagesExtensions or [])
  ++ [
    (py-final: py-prev: (prev.lib.listToAttrs (
      prev.lib.map (p: {
        name = p;
        value = py-final.callPackage ./pkgs/${p} {};
      }) py-pkgs)))
    ];

  # ESP8266
  gcc-xtensa-lx106-elf-bin = final.callPackage ./pkgs/esp8266/gcc-xtensa-lx106-elf-bin.nix { };
  esp8266-rtos-sdk = final.callPackage ./pkgs/esp8266/esp8266-rtos-sdk/esp8266-rtos-sdk.nix { };
  esp8266-nonos-sdk = final.callPackage ./pkgs/esp8266/esp8266-nonos-sdk/esp8266-nonos-sdk.nix { };

  # QEMU
  qemu-esp32 = final.callPackage ./pkgs/qemu-esp32 { };
}
