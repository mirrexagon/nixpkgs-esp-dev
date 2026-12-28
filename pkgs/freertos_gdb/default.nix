{
  fetchPypi,
  buildPythonPackage,

  # build deps
  setuptools,
}:
buildPythonPackage (final: {
  pname = "freertos-gdb";
  version = "1.0.4";
  pyproject = true;

  src = fetchPypi {
    inherit (final) pname version;
    sha256 = "sha256-lH/dlTX2PuZ89rX5zzpedHkqHvdVy+h6BzJ8rVFmkb8=";
  };

  build-system = [
    setuptools
  ];

  doCheck = false;

  meta = {
    homepage = "https://github.com/espressif/freertos-gdb";
  };
})
