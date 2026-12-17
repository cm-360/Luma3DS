{
  description = "Luma3DS 13.5 w/ ignore-cfgnor for Roxas";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    devkitNix = {
      url = "github:bandithedoge/devkitNix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    {
      self,
      nixpkgs,
      devkitNix,
    }:
    let
      forAllSystems =
        function:
        nixpkgs.lib.genAttrs nixpkgs.lib.systems.flakeExposed (
          system:
          function (
            import nixpkgs {
              inherit system;
              overlays = [
                devkitNix.overlays.default
                self.overlays.default
              ];
            }
          )
        );
    in
    {
      overlays.default =
        final: prev:
        let
          callPkg = fn: final.callPackage fn { };
        in
        {
          luma3ds = callPkg ./nix/pkgs/luma3ds/package.nix;
          firmtool = callPkg ./nix/pkgs/firmtool/package.nix;
          makerom = callPkg ./nix/pkgs/makerom/package.nix;
        };

      packages = forAllSystems (
        pkgs:
        let
          overlaidPkgs = self.overlays.default pkgs pkgs;
        in
        builtins.intersectAttrs overlaidPkgs pkgs
      );
    };
}
