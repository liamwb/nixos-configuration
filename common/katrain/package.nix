{
  lib,
  stdenv,
  buildPythonApplication,
  fetchFromGitHub,
  hatchling,
  certifi,
  chardet,
  docutils,
  ffpyplayer,
  kivy,
  pygame,
  pysgf,
  screeninfo,
  urllib3,
  websocket-client,
}:

buildPythonApplication rec {
  pname = "katrain";
  version = "1.20.1";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "sanderland";
    repo = "katrain";
    tag = "v${version}";
    hash = "sha256-QTn1M45+Ec2AnAAkCGW6gpt+qnVcYOVT6M6iGZdbLCI=";
  };

  pythonRelaxDeps = [
    "chardet"
    "certifi"
    "websocket-client"
    "ffpyplayer"
  ];

  build-system = [ hatchling ];

  dependencies = [
    certifi
    chardet
    docutils
    ffpyplayer
    kivy
    pysgf
    urllib3
    websocket-client
  ]
  ++ lib.optionals stdenv.hostPlatform.isDarwin [ pygame ]
  ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [ screeninfo ];

  meta = {
    homepage = "https://github.com/sanderland/katrain";
    description = "Improve your Baduk skills by training with KataGo!";
    mainProgram = "katrain";
    license = lib.licenses.mit;
  };
}
