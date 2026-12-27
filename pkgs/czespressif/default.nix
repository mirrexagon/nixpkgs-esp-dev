{
  fetchFromGitHub,
  buildPythonPackage,

  # build deps
  setuptools,

  # deps
  commitizen,

  just-bin,
  pre-commit,
  twine,

  pytest,
  pytest-cov,
  pytest-mock,
  pytest-sugar,
  syrup,
}:
buildPythonPackage (final: {
  pname = "czespressif";
  version = "1.4.0";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "espressif";
    repo = "esp-riscv-trace";
    rev = "v${final.version}";
    sha256 = "sha256-3xjdsgwxy/1cxvu+8bjrr03/4wrenamu5udtfynwuhu=";
  };

  build-system = [
    setuptools
  ];

  dependencies = [
    commitizen
  ];

  optional-dependencies = {
    dev = [
      just-bin,
      pre-commit,
      twine,
    ];
    test = [
      pytest,
      pytest-cov,
      pytest-mock,
      pytest-sugar,
      syrup,
    ];
  };
})
