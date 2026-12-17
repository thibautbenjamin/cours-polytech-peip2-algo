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




  # {
#   inputs = {
#     nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
#     flake-utils.url = "github:numtide/flake-utils";
#     forester.url = "git+https://tangled.org/jonmsterling.com/ocaml-forester?rev=3150fede59eb77e3521c2f01b61f2c5d6074d9a2";
#     opam-repository.url = "github:ocaml/opam-repository";
#     opam-repository.flake = false;
#     opam-nix = {
#       url = "github:tweag/opam-nix";
#       inputs.nixpkgs.follows = "nixpkgs";
#       inputs.opam-repository.follows = "opam-repository";
#     };
#   };
#   outputs = { self, nixpkgs, flake-utils, forester, opam-nix }:
#     flake-utils.lib.eachDefaultSystem (system:
#       let
#         pkgs = import nixpkgs { inherit system; };
#       in
#       {
#         devShells.default = pkgs.mkShell {
#           buildInputs = [
#             # opam-nix.packages.${system}.rocq
#             forester.packages.${system}.default
#             pkgs.git-crypt
#             pkgs.python3
#           ];
#         };
#       });
# }
