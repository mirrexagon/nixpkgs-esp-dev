{
  fetchPypi,
  buildPythonPackage,

  # build depenedencies
  setuptools,

  # dependencies
  cachecontrol,
  cffi,
  click,
  colorama,
  jsonref,

  pydantic,
  pydantic-core,
  pydantic-settings,
  pyparsing,

  packaging,
  pyyaml,
  ruamel-yaml,
  requests,
  requests-file,
  requests-toolbelt,
  schema,
  six,
  tqdm,
  typing-extensions,
  truststore,

  psutil,
  rich,
  rich-click,
  esp-pylib,
  pathvalidate,
}:
buildPythonPackage (final: {
  pname = "idf-component-manager";
  version = "3.1.3";
  pyproject = true;

  src = fetchPypi {
    inherit (final) version;
    pname = "idf_component_manager";
    sha256 = "sha256-RAim7+6z/p4FhTdArQw6tflknaCBPN6ofnH/Wb7SMzQ=";
  };

  build-system = [
    setuptools
  ];

  doCheck = false;

  dependencies = [
    cachecontrol
    cffi
    click
    colorama
    jsonref

    pydantic
    pydantic-core
    pydantic-settings
    pyparsing

    packaging
    pyyaml
    ruamel-yaml
    requests
    requests-file
    requests-toolbelt
    schema
    six
    tqdm
    typing-extensions
    truststore

    psutil
    rich
    rich-click
    esp-pylib
    pathvalidate
  ]
  ++ cachecontrol.optional-dependencies.filecache;

  meta = {
    homepage = "https://github.com/espressif/idf-component-manager";
  };
})
