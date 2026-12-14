{
  lib,
  buildPythonPackage,
  fetchPypi,
  hatchling,
  chardet,
}:
buildPythonPackage rec {
  pname = "pysgf";
  version = "1.1.0";
  pyproject = true;

  src = fetchPypi {
    inherit pname version;
    hash = "sha256-8PaRzU9Fj+ozR/mWUY2SZvI3bEX8J4t+n2rQZRjGlUk=";
  };

  build-system = [ hatchling ];

  dependencies = [ chardet ];

  pythonRelaxDeps = [ "chardet" ];

  pythonImportsCheck = [ "pysgf" ];

  meta = {
    description = "Simple parser for Go game records (SGF, NGF, GIB)";
    homepage = "https://pypi.org/project/pysgf/";
    license = lib.licenses.mit;
  };
}
