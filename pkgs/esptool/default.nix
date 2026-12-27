{
  fetchPypi,
  buildPythonPackage,

  # build deps
  setuptools,

  # deps
  argcomplete,
  bitstring,
  click,
  cryptography,
  ecdsa,
  esp-pylib,
  intelhex,
  pyserial,
  pyyaml,
  reedsolo,
  rich-click,
}:
buildPythonPackage (final: {
  pname = "esptool";
  version = "5.7.0";
  pyproject = true;

  src = fetchPypi {
    inherit (final) pname version;
    sha256 = "sha256-zF5mv6fg4BrIFMEmGKv1bi15PZKCeCD2V1XGwSgDTaU=";
  };

  build-system = [
    setuptools
  ];

  doCheck = false;

  dependencies = [
    intelhex
    argcomplete
    bitstring
    cryptography
    ecdsa
    pyserial
    reedsolo
    pyyaml

    rich-click
    click
    esp-pylib
  ];

  # Replaces esptool.py import with .esptool.py-wrapped
  postInstall = ''
    sed -i "2s|^|\n\
    #fix import esptool patch\n\
    import importlib.util\n\
    import importlib.machinery\n\
    esptool_loader = importlib.machinery.SourceFileLoader(\"esptool\", \"$out/bin/.esptool.py-wrapped\")\n\
    esptool_spec = importlib.util.spec_from_loader(\"esptool\", esptool_loader)\n\
    esptool_module = importlib.util.module_from_spec(esptool_spec)\n\
    esptool_spec.loader.exec_module(esptool_module)\n\
    sys.modules[\"esptool\"] = esptool_module\n\
    #end of fix import esptool patch\n|" $out/bin/esp_rfc2217_server.py
  '';

  meta = {
    homepage = "https://github.com/espressif/esptool";
  };
})
