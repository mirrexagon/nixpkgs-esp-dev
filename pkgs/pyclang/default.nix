{
  fetchPypi,
  buildPythonPackage,

  # build deps
  setuptools,
}:
buildPythonPackage (final: {
  pname = "pyclang";
  version = "0.6.3";
  pyproject = true;

  src = fetchPypi {
    inherit (final) pname version;
    sha256 = "sha256-CxFRwZhiGfQcuRpXcyQQlejSKD/qqPlHyYnGWE/E1Wo=";
  };

  build-system = [
    setuptools
  ];

  doCheck = false;

  meta = {
    homepage = "https://pypi.org/project/pyclang/";
  };
})
