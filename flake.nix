{
  description = "git conc - Conventional Commit helper";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
  };

  outputs = { self, nixpkgs }:
    let
      systems = [ "x86_64-linux" "aarch64-linux" "x86_64-darwin" "aarch64-darwin" ];
      forAllSystems = nixpkgs.lib.genAttrs systems;
    in
    {
      devShells = forAllSystems (system:
        let
          pkgs = nixpkgs.legacyPackages.${system};
        in
        {
          default = pkgs.mkShell {
            inputsFrom = [ self.packages.${system}.default ];

            packages = with pkgs; [
              git
              gnumake
              golangci-lint
            ];
          };
        }
      );
      packages = forAllSystems (system:
        let
          pkgs = nixpkgs.legacyPackages.${system};
          buildGoModule = pkgs.buildGoModule.override { go = pkgs.go_latest; };
        in
        {
          default = buildGoModule {
            pname = "git-conc";
            src = self;
            version = self.shortRev or self.dirtyShortRev;
            vendorHash = "sha256-ReesZKVlikp1JCqf6+feKaKhqAog9LA+pNyvhs58ALQ=";
          };
        }
      );
    };
}
