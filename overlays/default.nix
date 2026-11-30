{ inputs }:
[
  # Firefox add-ons (nur.repos.rycee.firefox-addons)
  inputs.nur.overlays.default
  # Bleeding-edge emacs, used by modules/home/common/emacs.nix
  inputs.emacs-overlay.overlays.default
  # pkgs.calm, used by modules/home/{linux/packages,darwin/default}.nix
  inputs.calm.overlays.default
  # Keep Zotero on the release channel on Linux (NixOS/nixpkgs#568692).
  (_final: prev: prev.lib.optionalAttrs prev.stdenv.hostPlatform.isLinux {
    inherit (inputs.nixpkgs-stable.legacyPackages.${prev.stdenv.hostPlatform.system}) zotero;
  })
]
