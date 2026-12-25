{
  description = "How many bolts are in Ölandsbron? Empirical forensics + Lean 4 formal proof.";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs = { self, nixpkgs }:
    let
      systems = [ "x86_64-linux" "aarch64-linux" "x86_64-darwin" "aarch64-darwin" ];
      forAllSystems = f: nixpkgs.lib.genAttrs systems (system: f nixpkgs.legacyPackages.${system});
    in {
      checks = forAllSystems (pkgs: {
        lean-proof = pkgs.runCommand "olandsbron-lean-proof" {
          nativeBuildInputs = [ pkgs.lean4 ];
        } ''
          cp ${./proof/OlandsbronBolts.lean} OlandsbronBolts.lean
          cat >> OlandsbronBolts.lean <<'EOF'
          #print axioms OlandsbronBolts.BridgeModel.total_bolts_bounds
          #print axioms OlandsbronBolts.BridgeModel.total_bolts_if_all_cast_in
          #print axioms OlandsbronBolts.BridgeModel.total_bolts_if_cast_in_and_full_tray
          #print axioms OlandsbronBolts.BridgeModel.nilecity_refuted
          #print axioms OlandsbronBolts.BridgeModel.blog_20k_refuted
          #print axioms OlandsbronBolts.BridgeModel.railings_strict_majority
          #print axioms OlandsbronBolts.baseModel_exact_total
          #print axioms OlandsbronBolts.BridgeModel1995.total_bolts_1995_bounds
          #print axioms OlandsbronBolts.BridgeModel1995.nilecity_1995_refuted
          #print axioms OlandsbronBolts.BridgeModel1995.blog_20k_1995_refuted
          #print axioms OlandsbronBolts.BridgeModel1995.railings_1995_three_quarters
          #print axioms OlandsbronBolts.bridge_gained_bolts_1995_to_2026
          #print axioms OlandsbronBolts.baseModel1995_exact_total
          #print axioms OlandsbronBolts.base_bolts_added_since_1995
          EOF
          out_log=$(lean OlandsbronBolts.lean 2>&1)
          echo "$out_log"
          if echo "$out_log" | grep -Eq 'sorryAx|warning:'; then
            echo "ERROR: Proof uses sorryAx or emitted warnings!" >&2
            exit 1
          fi
          echo "$out_log" > $out
        '';

        python-estimate = pkgs.runCommand "olandsbron-python-estimate" {
          nativeBuildInputs = [ pkgs.python3 ];
        } ''
          python3 ${./estimate.py} --test
          python3 ${./estimate.py} > $out
        '';
      });

      packages = forAllSystems (pkgs: {
        default = pkgs.runCommand "olandsbron-bolts-verified" {
          nativeBuildInputs = [ pkgs.lean4 pkgs.python3 ];
        } ''
          mkdir -p $out
          cp ${./proof/OlandsbronBolts.lean} OlandsbronBolts.lean
          lean OlandsbronBolts.lean
          python3 ${./estimate.py} --test
          python3 ${./estimate.py} > $out/estimate.txt
          cp ${./CASE.md} $out/CASE.md
          cp ${./SOURCES.md} $out/SOURCES.md
        '';
      });

      devShells = forAllSystems (pkgs: {
        default = pkgs.mkShell {
          packages = [ pkgs.lean4 pkgs.python3 ];
        };
      });
    };
}
