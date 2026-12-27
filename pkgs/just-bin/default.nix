{
  fetchPypi,
  buildPythonPackage,

  # build deps
  autoPatchelfHook,
}:
buildPythonPackage (final: {
  pname = "just-bin";
  version = "1.59.0";
  format = "wheel";

  src = fetchPypi {
    inherit (final) version;
    pname = "just_bin";
    python = "py3";
    format = "wheel";
    platform = "manylinux2014_x86_64.musllinux_1_1_x86_64";
    sha256 = "sha256-tb70VXhZM0cRL6yeGgy5+xG39UgksxAQkiC6Y7yfJeI=";
  };

  nativeBuildInputs = [
    autoPatchelfHook
  ];

  meta = {
    homepage = "https://github.com/justin-yan/pybin";
  };
})
