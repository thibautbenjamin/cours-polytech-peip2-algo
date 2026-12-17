{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
    opam-repository.url = "github:ocaml/opam-repository";
    opam-repository.flake = false;
    opam-nix = {
      url = "github:tweag/opam-nix";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.opam-repository.follows = "opam-repository";
    };
    forester.url = "git+https://tangled.org/jonmsterling.com/ocaml-forester";
    forester.inputs.opam-nix.follows = "opam-nix";
    forester.inputs.nixpkgs.follows = "nixpkgs";
    forester.inputs.opam-repository.follows = "opam-repository";
  };

  outputs = { forester, nixpkgs, flake-utils, ... }:
    flake-utils.lib.eachDefaultSystem (system:
      let pkgs = import nixpkgs { inherit system; }; in
      {
        devShells.default = pkgs.mkShell {
          buildInputs = [ pkgs.git-crypt pkgs.python3 forester.legacyPackages.${system}.forester ];
        };
      });
}
