{
  fetchPypi,
  buildPythonPackage,

  # build deps
  setuptools,

  # deps
  cryptography,
}:
buildPythonPackage (final: {
  pname = "esp-idf-nvs-partition-gen";
  version = "0.1.9";
  pyproject = true;

  src = fetchPypi {
    inherit (final) version;
    pname = "esp_idf_nvs_partition_gen";
    hash = "sha256-Q6ObVLJDGJ6REJpOmZaMhk8y4g4Ne5wzBSu9JqXxaQ8=";
  };

  build-system = [
    setuptools
  ];

  dependencies = [
    cryptography
  ];

  pythonImportsCheck = [ "esp_idf_nvs_partition_gen" ];

  meta = {
    homepage = "https://pypi.org/project/esp-idf-nvs-partition-gen/";
  };
})
