{
  lib,
  buildPythonPackage,
  fetchPypi,
  setuptools,
}:

buildPythonPackage rec {
  pname = "idf-drivers-gdb";
  version = "0.1.1";
  pyproject = true;

  src = fetchPypi {
    pname = "idf_drivers_gdb";
    inherit version;
    hash = "sha256-3Jct+5sQawuIO0G7+MPtnL7oqXNnx17uq3csVzyEVcA=";
  };

  build-system = [ setuptools ];

  pythonImportsCheck = [ "idf_drivers_gdb" ];

  meta = {
    description = "Python module for user-friendly view of ESP-IDF driver objects in GDB";
    homepage = "https://github.com/espressif/idf-drivers-gdb";
    license = lib.licenses.asl20;
  };
}
