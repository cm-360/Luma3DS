{
  lib,
  devkitNix,
  makerom,
  firmtool,
}:
devkitNix.stdenvARM.mkDerivation (finalAttrs: {
  pname = "Luma3DS";
  version = "13.5";

  src = ../../..;

  makeFlags =
    let
      safeGet = parts: i: if i < builtins.length parts then builtins.elemAt parts i else "0";

      parts = lib.splitString "." finalAttrs.version;

      versionMajor = safeGet parts 0;
      versionMinor = safeGet parts 1;
      versionBuild = safeGet parts 2;
    in
    [
      "REVISION=v${finalAttrs.version}"
      "VERSION_MAJOR=${versionMajor}"
      "VERSION_MINOR=${versionMinor}"
      "VERSION_BUILD=${versionBuild}"
      "IS_RELEASE=1"
    ];

  buildInputs = [
    makerom
    firmtool
  ];

  installPhase = ''
    install -Dm644 boot.firm $out/boot.firm
  '';

  meta = {
    description = ''Nintendo 3DS "Custom Firmware"'';
    homepage = "https://github.com/LumaTeam/Luma3DS";
    license = lib.licenses.gpl3;
    platforms = lib.platforms.linux;
  };
})
