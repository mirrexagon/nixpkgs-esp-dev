{
  fetchPypi,
  buildPythonPackage,

  # build deps
  setuptools,

  # deps
  pyyaml,
  rich,
}:
buildPythonPackage (final: {
  pname = "esp-idf-size";
  version = "1.7.1";
  pyproject = true;

  src = fetchPypi {
    inherit (final) version;
    pname = "esp_idf_size";
    sha256 = "sha256-labUYKJukzADWq8eHCXM83FgVJdWIUMgzMqEBNl9zBs=";
  };

  build-system = [
    setuptools
  ];

  doCheck = false;

  dependencies = [
    pyyaml
    rich
  ];

  meta = {
    homepage = "https://github.com/espressif/esp-idf-size";
  };
})
