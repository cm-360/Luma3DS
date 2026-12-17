{
  lib,
  fetchFromGitHub,
  python3Packages,
}:
let
  inherit (python3Packages)
    buildPythonApplication
    setuptools
    pycryptodome
    ;
in
buildPythonApplication (finalAttrs: {
  pname = "firmtool";
  version = "1.4";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "TuxSH";
    repo = "firmtool";
    rev = "v${finalAttrs.version}";
    hash = "sha256-7fvMeHbbkOEIutLiZt+zU8ZNBgrX6WRq66NIOyDgRV0=";
  };

  build-system = [ setuptools ];
  propagatedBuildInputs = [ pycryptodome ];

  meta = {
    description = "A tool to parse, extract, and build 3DS firmware files";
    homepage = "https://github.com/TuxSH/firmtool";
    license = lib.licenses.bsd3;
    platforms = lib.platforms.linux;
    mainProgram = "firmtool";
  };
})
