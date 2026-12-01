{inputs, ...}: {
  flake.modules.nixos.overlays = {
    nixpkgs.config.allowUnfree = true;

    imports = [
      inputs.mangowm.nixosModules.mango
    ];

    nixpkgs.overlays = [
      inputs.nix-cachyos-kernel.overlays.pinned
      inputs.spotx-nix.overlays.default
      (final: prev: let
        system = final.stdenv.hostPlatform.system;
      in {
        zed-editor-bin = final.callPackage ../../packages/zed-editor-bin.nix {};
        vibe = final.callPackage ../../packages/vibe.nix {};

        hyprmoncfg = prev.hyprmoncfg.overrideAttrs (_: rec {
          version = "1.30.0";
          src = final.fetchFromGitHub {
            owner = "crmne";
            repo = "hyprmoncfg";
            tag = "v${version}";
            hash = "sha256-BK2vnR1cltmy4ngP6blRSLvKk/FOT1ILusU0meb9X90=";
          };
          vendorHash = "sha256-wpSKWfc8EO+luoICZmxsrQitBD2M+1zPDNukLCF0+/Y=";
        });
        ttf-ms-win11-auto = inputs.win11-fonts.packages.${system}.ttf-ms-win11-auto;

        hadolint = let
          isUnpatched = drv:
            (drv.patches or [])
            == []
            && !(final.lib.hasInfix "jailbreak-cabal" (drv.postPatch or ""))
            && !(final.lib.hasInfix "Replace Cabal file with edited version" (drv.prePatch or ""));
          ghc912OrNewer = final.lib.versionAtLeast prev.haskellPackages.ghc.version "9.12";
          fixLanguageDocker =
            ghc912OrNewer
            && prev.haskellPackages.language-docker.version == "16.0.0"
            && isUnpatched prev.haskellPackages.language-docker;
          fixSpdx =
            ghc912OrNewer
            && prev.haskellPackages.spdx.version == "1.1.0.1"
            && isUnpatched prev.haskellPackages.spdx;
        in
          if fixLanguageDocker || fixSpdx
          then
            prev.haskell.lib.compose.justStaticExecutables (
              prev.haskellPackages.hadolint.override (
                final.lib.optionalAttrs fixLanguageDocker {
                  language-docker = prev.haskell.lib.compose.doJailbreak prev.haskellPackages.language-docker;
                }
                // final.lib.optionalAttrs fixSpdx {
                  spdx = prev.haskell.lib.compose.doJailbreak prev.haskellPackages.spdx;
                }
              )
            )
          else prev.hadolint;
      })
    ];
  };

  flake.modules.homeManager.overlays = {
    imports = [
      inputs.noctalia.homeModules.default
      inputs.mangowm.hmModules.mango
    ];
  };
}
