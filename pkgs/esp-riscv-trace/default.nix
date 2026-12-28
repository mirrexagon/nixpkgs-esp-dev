{
  fetchFromGitHub,
  buildPythonPackage,

  # build deps
  setuptools,

  # deps
  commitizen,
  czespressif,
  esp-pylib,
  pre-commit,
  pyelftools,
  pytest,
  rich,
  rich-click,
}:
buildPythonPackage (final: {
  pname = "esp-riscv-trace";
  version = "0.4.0";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "espressif";
    repo = "esp-riscv-trace";
    rev = "v${final.version}";
    sha256 = "sha256-3XJdsgwXy/1CxVU+8bjRr03/4WreNAMu5UDTfYNwuHU=";
  };

  build-system = [
    setuptools
  ];

  dependencies = [
    esp-pylib
    pyelftools
    rich
    rich-click
  ] ++ esp-pylib.optional-dependencies.cli ++ esp-pylib.optional-dependencies.ide;

  optional-dependencies = {
    dev = [
      pre-commit
      commitizen
      czespressif
    ];
    test = [
      pytest
    ];
  };
})
