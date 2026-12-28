{
  fetchFromGitHub,
  buildPythonPackage,

  # build deps
  setuptools,

  # deps
  click,
  pyyaml,
  rich,
}:
buildPythonPackage (final: {
pname = "esp-idf-diag";
  version = "0.2.0";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "espressif";
    repo = "esp-idf-diag";
    rev = "v${final.version}";
    sha256 = "sha256-SWwJ8xhgYUNT5Wbb93Y9eW9zlAZtr4WBo+DDrTtBZoU=";
  };

  build-system = [
    setuptools
  ];

  doCheck = false;

  propagatedBuildInputs = [
    click
    pyyaml
    rich
  ];

  meta = {
    homepage = "https://github.com/espressif/esp-idf-diag";
    description = "Diagnostic tool for ESP-IDF";
  };
})
