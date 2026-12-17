{
  lib,
  stdenv,
  fetchFromGitHub,
}:
stdenv.mkDerivation (finalAttrs: {
  pname = "makerom";
  version = "0.19.0";

  src = fetchFromGitHub {
    owner = "3DSGuy";
    repo = "Project_CTR";
    rev = "makerom-v${finalAttrs.version}";
    hash = "sha256-GvEzv97DqCsaDWVqDpajQRWYe+WM8xCYmGE0D3UcSrM=";
  };

  sourceRoot = "${finalAttrs.src.name}/makerom";

  enableParallelBuilding = true;

  preBuild = ''
    make -j $NIX_BUILD_CORES deps
  '';

  env.NIX_CFLAGS_COMPILE = "-O0";

  installPhase = ''
    mkdir $out/bin -p
    cp bin/makerom${stdenv.hostPlatform.extensions.executable} $out/bin/
  '';

  meta = {
    description = "CLI tool for creating CTR (Nintendo 3DS) ROM images";
    homepage = "https://github.com/3DSGuy/Project_CTR/tree/master/makerom";
    license = lib.licenses.mit;
    platforms = with lib.platforms; linux ++ darwin;
    mainProgram = "makerom";
  };
})
