{
  description = "Firecrawl CLI packaged from GitHub releases";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
  };

  outputs =
    { self, nixpkgs, ... }:
    let
      forAllSystems =
        f:
        nixpkgs.lib.genAttrs [
          "aarch64-darwin"
          "x86_64-darwin"
          "aarch64-linux"
          "x86_64-linux"
        ] (system: f nixpkgs.legacyPackages.${system});
    in
    {
      packages = forAllSystems (pkgs: {
        firecrawl-cli = pkgs.callPackage ./firecrawl-cli.nix { };
        default = self.packages.${pkgs.system}.firecrawl-cli;
      });

      apps = forAllSystems (pkgs: {
        firecrawl-cli = {
          type = "app";
          program = "${self.packages.${pkgs.system}.firecrawl-cli}/bin/firecrawl";
        };
        default = self.apps.${pkgs.system}.firecrawl-cli;
      });

      overlays.default = final: prev: {
        firecrawl-cli = final.callPackage ./firecrawl-cli.nix { };
      };
    };
}
