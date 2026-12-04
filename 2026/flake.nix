{
  description = "Advent of Code 2026 (Fortran)";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
  };

  outputs = { nixpkgs, ... }:
    let
      systems = [
        "aarch64-darwin"
        "aarch64-linux"
        "x86_64-darwin"
        "x86_64-linux"
      ];

      forEachSystem = f: nixpkgs.lib.genAttrs systems (system: f nixpkgs.legacyPackages.${system});
    in
    {
      devShells = forEachSystem (pkgs:
        let
          # nixpkgs installs the Fortran Package Manager as `fortran-fpm` (the
          # name `fpm` is taken by an unrelated package manager), but fpm
          # itself, the docs and the neovim neotest adapter all call `fpm`.
          fpm = pkgs.runCommand "fpm" { } ''
            mkdir -p $out/bin
            ln -s ${pkgs.fortran-fpm}/bin/fortran-fpm $out/bin/fpm
          '';
        in
        {
          default = pkgs.mkShell {
            packages = [
              fpm
              pkgs.fortls
              pkgs.fprettify
              pkgs.gfortran
              pkgs.git # fpm fetches test-drive with git
              pkgs.hyperfine
              pkgs.just
            ] ++ pkgs.lib.optional pkgs.stdenv.isLinux pkgs.gdb;
          };
        });

      formatter = forEachSystem (pkgs: pkgs.nixpkgs-fmt);
    };
}
