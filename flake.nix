{
  description = "How many bolts are in Ölandsbron? Empirical forensics + Lean 4 formal proof.";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs = { self, nixpkgs }:
    let
      systems = [ "x86_64-linux" "aarch64-linux" "x86_64-darwin" "aarch64-darwin" ];
      forAllSystems = f: nixpkgs.lib.genAttrs systems (system: f nixpkgs.legacyPackages.${system});

      verifyLeanScript = ''
        install -m 644 ${./proof/OlandsbronBolts.lean} OlandsbronBolts.lean
        cat >> OlandsbronBolts.lean <<'EOF'
        #print axioms OlandsbronBolts.post_spacing_floor_mm
        #print axioms OlandsbronBolts.nominal_post_count_floor
        #print axioms OlandsbronBolts.BridgeModel.total_bolts_bounds_unconditional
        #print axioms OlandsbronBolts.BridgeModel.total_bolts_bounds
        #print axioms OlandsbronBolts.BridgeModel.total_bolts_if_all_cast_in
        #print axioms OlandsbronBolts.BridgeModel.total_bolts_if_cast_in_and_full_tray
        #print axioms OlandsbronBolts.BridgeModel.nilecity_refuted_unconditional
        #print axioms OlandsbronBolts.BridgeModel.nilecity_refuted
        #print axioms OlandsbronBolts.BridgeModel.blog_20k_refuted_unconditional
        #print axioms OlandsbronBolts.BridgeModel.blog_20k_refuted
        #print axioms OlandsbronBolts.BridgeModel.post_bolts_alone_beat_20k
        #print axioms OlandsbronBolts.BridgeModel.railings_strict_majority
        #print axioms OlandsbronBolts.baseModel_exact_total
        #print axioms OlandsbronBolts.BridgeModel1995.total_bolts_1995_bounds_unconditional
        #print axioms OlandsbronBolts.BridgeModel1995.total_bolts_1995_bounds
        #print axioms OlandsbronBolts.BridgeModel1995.nilecity_1995_refuted_unconditional
        #print axioms OlandsbronBolts.BridgeModel1995.nilecity_1995_refuted
        #print axioms OlandsbronBolts.BridgeModel1995.blog_20k_1995_refuted_unconditional
        #print axioms OlandsbronBolts.BridgeModel1995.blog_20k_1995_refuted
        #print axioms OlandsbronBolts.BridgeModel1995.railings_1995_three_quarters
        #print axioms OlandsbronBolts.bridge_gained_bolts_1995_to_2026_same_bpp
        #print axioms OlandsbronBolts.bridge_gained_bolts_1995_to_2026
        #print axioms OlandsbronBolts.baseModel1995_exact_total
        #print axioms OlandsbronBolts.base_bolts_added_since_1995
        EOF
        if ! out_log=$(lean OlandsbronBolts.lean 2>&1); then
          echo "$out_log"
          exit 1
        fi
        echo "$out_log"
        # Reject warnings, sorryAx, and ANY custom axiom outside Lean 4's standard 3 axioms
        if echo "$out_log" | grep -Eq 'sorryAx|warning:|error:'; then
          echo "ERROR: Proof uses sorryAx or emitted warnings/errors!" >&2
          exit 1
        fi
        # Normalize multi-line axiom lists and enforce strict standard-axiom allowlist
        normalized=$(echo "$out_log" | tr '\n' ' ' | tr -s ' ' | sed "s/'OlandsbronBolts\./\n'OlandsbronBolts./g" | grep "^'OlandsbronBolts\.")
        if [ "$(echo "$normalized" | wc -l)" -ne 24 ]; then
          echo "ERROR: Expected 24 axiom-checked theorems!" >&2
          exit 1
        fi
        if echo "$normalized" | grep -Ev "^'OlandsbronBolts\.[^']+' (does not depend on any axioms|depends on axioms: \[(propext|Classical\.choice|Quot\.sound|, )+\])[[:space:]]*$"; then
          echo "ERROR: Non-standard or custom axiom detected!" >&2
          exit 1
        fi
      '';
    in {
      checks = forAllSystems (pkgs: {
        lean-proof = pkgs.runCommand "olandsbron-lean-proof" {
          nativeBuildInputs = [ pkgs.lean4 ];
        } ''
          ${verifyLeanScript}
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
          ${verifyLeanScript}
          echo "$out_log" > $out/lean-axioms.txt
          python3 ${./estimate.py} --test
          python3 ${./estimate.py} > $out/estimate.txt
          cp ${./README.md} $out/README.md
          cp ${./README.sv.md} $out/README.sv.md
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
