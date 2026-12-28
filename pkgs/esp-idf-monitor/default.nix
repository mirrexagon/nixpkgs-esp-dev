{
  fetchPypi,
  buildPythonPackage,

  # build deps
  setuptools,

  # deps
  esp-coredump,
  esp-idf-panic-decoder,
  pyelftools,
  pyserial,
}:
buildPythonPackage (final: {
  pname = "esp-idf-monitor";
  version = "1.11.0";
  pyproject = true;

  src = fetchPypi {
    inherit (final) version;
    pname = "esp_idf_monitor";
    sha256 = "sha256-ftCH1KaV11zb18FRnZaArSflRvH90xmkUNHkcOM2+50=";
  };

  build-system = [
    setuptools
  ];

  doCheck = false;

  dependencies = [
    pyserial
    esp-coredump
    pyelftools
    esp-idf-panic-decoder
  ];

  meta = {
    homepage = "https://github.com/espressif/esp-idf-monitor";
  };
})
