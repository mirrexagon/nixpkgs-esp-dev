{
  fetchPypi,
  buildPythonPackage,

  # build deps
  setuptools,

  # deps
  esp-pylib,
  intelhex,
  kconfiglib,
  pyparsing,
  rich,
  textual,
}:
buildPythonPackage (final: {
  pname = "esp-idf-kconfig";
  version = "3.15.0";
  pyproject = true;

  src = fetchPypi {
    inherit (final) version;
    pname = "esp_idf_kconfig";
    sha256 = "sha256-Dzq5hM1A4dD3Ek3OtIePcOdB/BOAUfYBW2leK8FT5V4=";
  };

  build-system = [
    setuptools
  ];

  doCheck = false;

  dependencies = [
    kconfiglib

    # These packages aren't declared as dependencies but will fail idf.py's
    # initial dependency check.
    intelhex
    rich

    esp-pylib
    pyparsing
    textual
  ];

  meta = {
    homepage = "https://github.com/espressif/esp-idf-kconfig";
  };
})
