# Use nix-update from this flake's locked nixpkgs (not the registry's nixpkgs-weekly),
# so it moves with flake.lock. Needs nix-update >= 1.17.0 for Nix 2.35's lazy flake sources.
NIX_UPDATE ?= nix run --inputs-from . nixpkgs\#nix-update --
.PHONY: update-home-manager update-local-packages update-skill-sources update-weekly

update-local-packages:
	$(NIX_UPDATE) --flake --use-github-releases --override-filename packages/dbxcli.nix dbxcli

update-skill-sources:
	$(NIX_UPDATE) --flake --version=branch --src-only --override-filename packages/skill-sources.nix openai-skills

update-home-manager:
	nix flake update

update-weekly:
	$(MAKE) update-home-manager
	$(MAKE) update-local-packages
	$(MAKE) update-skill-sources
