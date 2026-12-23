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
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
      vim-config = (import ./nixvim) { inherit nixvim system; };
    in
    {
      devShells.${system}.default = pkgs.mkShell {
        buildInputs = [
          vim-config.config.build.package
        ];
      };
    };
}
