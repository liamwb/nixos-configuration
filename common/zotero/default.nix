# temp fix for zotero's jank
# see https://github.com/NixOS/nixpkgs/issues/609634
{ lib, ... }:
let
  fixPostPatch =
    pp:
    let
      oldCrl = "/nix/store/g2snc8hqrvqxx8bqpa5a0m1snp5l4lv9-firefox-onecrl";
      plain = builtins.unsafeDiscardStringContext pp;
      ctx = builtins.getContext pp;
      keep = removeAttrs ctx (lib.filter (lib.hasSuffix "-firefox-onecrl.drv") (lib.attrNames ctx));
    in
    assert lib.assertMsg (lib.hasInfix oldCrl plain)
      "zotero onecrl overlay is stale: nixpkgs changed the file; update or remove it";
    builtins.appendContext (builtins.replaceStrings [ oldCrl ] [ "${./firefox-onecrl}" ] plain) keep;
in
{
  nixpkgs.overlays = [
    (final: prev: {
      zotero = prev.zotero.overrideAttrs (old: {
        postPatch = fixPostPatch old.postPatch;
        npmDeps = old.npmDeps.overrideAttrs (o: {
          postPatch = fixPostPatch o.postPatch;
        });
      });
    })
  ];
}
