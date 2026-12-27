{
  fetchPypi,
  buildPythonPackage,

  # build deps
  setuptools,

  # deps
  construct,
  esp-pylib,
  esp-riscv-trace,
  esptool,
  pygdbmi,
}:
buildPythonPackage (final: {
  pname = "esp-coredump";
  version = "1.19.0";
  pyproject = true;

  src = fetchPypi {
    inherit (final) version;
    pname = "esp_coredump";
    sha256 = "sha256-4hMQdqN0npO5nwcHaGvFpl/G5FAqvQ9WN/DTTuiQzew=";
  };

  build-system = [
    setuptools
  ];

  doCheck = false;

  dependencies = [
    construct
    pygdbmi
    esptool

    esp-riscv-trace
    esp-pylib
  ] ++ esp-pylib.optional-dependencies.cli ++ esp-pylib.optional-dependencies.ide;

  meta = {
    homepage = "https://github.com/espressif/esp-coredump";
  };
})
