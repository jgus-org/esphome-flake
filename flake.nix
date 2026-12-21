{
  description = "Pinned ESPHome firmware builder";

  inputs = {
    flake-lib = {
      inputs.nixpkgs.follows = "nixpkgs";
      url = "github:jgus-org/flake-lib/v1";
    };
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs =
    {
      self,
      flake-lib,
      nixpkgs,
      ...
    }:
    let
      pin = import ./pin.nix;
      upstream = {
        owner = "esphome";
        pin = pin;
        repo = "esphome";
        type = "github";
      };
    in
    flake-lib.lib.mkPythonFlake {
      inherit nixpkgs self upstream;
      payload = {
        checks =
          { pkgs, ... }:
          {
            esphome-device-builder = pkgs.esphome-device-builder.overrideAttrs (_: {
              doCheck = false;
              doInstallCheck = false;
            });
          };
        packages =
          { pkgs, ... }:
          {
            esphome =
              (pkgs.callPackage "${nixpkgs.outPath}/pkgs/by-name/es/esphome/package.nix" { }).overrideAttrs
                (_: {
                  __intentionallyOverridingVersion = true;
                  doCheck = false;
                  doInstallCheck = false;
                  src = pkgs.fetchFromGitHub {
                    inherit (upstream) owner repo;
                    hash = pin.sourceHash;
                    rev = pin.sourceRev;
                  };
                  version = pin.version;
                });
          };
      };
      updateBranches = {
        minimumTrackingVersion = "2026.11.0";
        trackStableOnly = true;
      };
    };
}
