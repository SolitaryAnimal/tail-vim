{
  inputs = {
    nixpkgs.url = "nixpkgs";
    nixvim = {
      url = "github:nix-community/nixvim";
    };
  };

  outputs =
    {
      self,
      nixpkgs,
      nixvim,
      ...
    }@inputs:
    let

      systems = [
        "x86_64-linux"
        "aarch64-linux"
      ];
      forAllSystems = f: nixpkgs.lib.genAttrs systems f;
    in
    {
      devShells = forAllSystems (
        system:
        let
          pkgs = nixpkgs.legacyPackages.${system};
        in
        {
          default = pkgs.mkShell {
            buildInputs = [
              self.packages.${system}.tail-vim
            ];
          };
        }
      );

      packages = forAllSystems (
        system:
        let
          vim-config = self.lib.mkTailVim { inherit system; };
        in
        rec {
          default = tail-vim;
          tail-vim = vim-config.config.build.package;
        }
      );

      nixvimModules = rec {
        default = tail-vim;
        tail-vim = import ./nixvim;
      };

      lib = {
        mkTailVim = (import ./default.nix) { inherit nixvim; };
      };
    };
}
