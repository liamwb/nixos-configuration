# Builds katrain (https://github.com/sanderland/katrain). Originally based on
# https://github.com/NixOS/nixpkgs/pull/408590/ (thanks iofq).
#
# katrain requires Python < 3.14 and kivy 2.3.x (SDL2). nixpkgs currently ships
# a kivy master snapshot that has moved to SDL3 but is built without it (no
# window provider), so we pin kivy to the 2.3.2 release here.
{
  config,
  pkgs,
  lib,
  ...
}:

let
  customPython = pkgs.python313.override {
    self = customPython;
    packageOverrides = pself: psuper: {
      pysgf = pself.callPackage ./pysgf.nix { };

      kivy = psuper.kivy.overridePythonAttrs (old: {
        version = "2.3.2";
        src = pkgs.fetchFromGitHub {
          owner = "kivy";
          repo = "kivy";
          tag = "2.3.2";
          hash = "sha256-NUgKBUABQg1UUZgdRnaLwkVVVuPkIcuVzYsAORLID0M=";
        };
        # kivy 2.3.2 needs cython <= 3.0.11; newer cython fails to compile it.
        build-system = [
          pself.setuptools
          (pself.cython.overridePythonAttrs {
            version = "3.0.11";
            src = pkgs.fetchFromGitHub {
              owner = "cython";
              repo = "cython";
              tag = "3.0.11";
              hash = "sha256-ZyDNv95eS9YrVHIh5C/Xq8OvfX1cnI3f9GjA+OfaONA=";
            };
          })
        ];
        # The nixpkgs postPatch targets the master snapshot's pyproject.toml.
        postPatch = ''
          substituteInPlace pyproject.toml \
            --replace-fail "setuptools~=69.2.0" "setuptools" \
            --replace-fail "wheel~=0.44.0" "wheel" \
            --replace-fail "packaging>=24.0,<26" "packaging" \
            --replace-fail "cython>=0.29.1,<=3.0.11" "cython"
          substituteInPlace kivy/lib/mtdev.py \
            --replace-fail "LoadLibrary('libmtdev.so.1')" "LoadLibrary('${lib.getLib pkgs.mtdev}/lib/libmtdev.so.1')"
        '';
      });
    };
  };

  katrain = customPython.pkgs.callPackage ./package.nix { };

  # katrain >= 1.19 bundles a transformer model that needs KataGo >= 1.17.1;
  # nixpkgs currently has 1.16.5.
  katago = pkgs.katagoCPU.overrideAttrs (old: rec {
    version = "1.18.2";
    src = pkgs.fetchFromGitHub {
      owner = "lightvector";
      repo = "katago";
      tag = "v${version}";
      hash = "sha256-Zotrh4bnMvQkTRfGznxj8VYTZ9qjBVDwrJ/1XF6olIE=";
    };
  });

  # Overlay to make katrain available as pkgs.katrain (for the module)
  katrainOverlay = self: super: { katrain = katrain; };
in
{
  imports = [ ./module.nix ];
  nixpkgs.overlays = [ katrainOverlay ];

  programs.katrain = {
    enable = true;
    withWlClipboard = true; # or withXClip for X11
    katago = {
      enable = true;
      package = katago;
    };
  };
}
