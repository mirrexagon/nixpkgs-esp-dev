{
  fetchPypi,
  buildPythonPackage,

  # build deps
  setuptools,

  # eps
  pyelftools,
}:
buildPythonPackage (final: {
  pname = "esp-idf-panic-decoder";
  version = "1.4.1";
  pyproject = true;

  build-system = [
    setuptools
  ];

  src = fetchPypi {
    inherit (final) version;
    pname = "esp_idf_panic_decoder";
    sha256 = "sha256-l0HQFZlWB0PkiK4EkiIotYBkX5hXHCu9v+f0noUcKwM=";
  };

  doCheck = false;

  dependencies = [
    pyelftools
  ];

  meta = {
    homepage = "https://github.com/espressif/esp-idf-panic-decoder";
  };
})
