{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs =
    { self, nixpkgs }:
    let
      inherit (nixpkgs) lib;
    in
    {
      packages = lib.genAttrs lib.systems.flakeExposed (
        system:
        let
          pkgs = import nixpkgs {
            inherit system;
            config.allowUnfree = true;
          };
        in
        {
          default = pkgs.stdenvNoCC.mkDerivation {
            pname = "microsoft-fonts";
            version = "1.0";

            src = self;

            dontBuild = true;

            installPhase = ''
              runHook preInstall

              install -Dm644 *.ttf -t "$out/share/fonts/truetype/"

              runHook postInstall
            '';

            meta = {
              description = "Microsoft fonts. Renders corefonts and vista-fonts redundant.";
              license = lib.licenses.unfree;
            };
          };
        }
      );
    };
}
