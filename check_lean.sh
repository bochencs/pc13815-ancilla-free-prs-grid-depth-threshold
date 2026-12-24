#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "$0")" && pwd)"
LEAN_DIR="$ROOT_DIR/lean"
export PATH="$HOME/.elan/bin:$PATH"

cd "$LEAN_DIR"
echo "=== Lean toolchain ==="
lean --version | sed -E 's/, [a-z0-9_]+-[a-z0-9_]+-[a-z0-9._]+,/,/'
echo "=== Building PC13815 (warningAsError=true, zero external deps) ==="
lake clean
lake build

echo "=== Axiom audit (#print axioms) ==="
lake env lean --stdin <<'EOF'
import PC13815

#print axioms PC13815.LightConePurity.bernoulli_upper_ratio
#print axioms PC13815.LightConePurity.three_dim_exp_bound
#print axioms PC13815.LightConePurity.lightcone_defect_le_half_volume
#print axioms PC13815.LightConePurity.cauchy_schwarz_sum_sq
#print axioms PC13815.LightConePurity.s4_cycle_histogram_eq
#print axioms PC13815.LightConePurity.haar_purity_variance_numerator_id
#print axioms PC13815.LightConePurity.haar_purity_variance_bounds
#print axioms PC13815.LightConePurity.swap_test_bias_cross_mul

#print axioms PC13815.OpenChainPhaseRigidity.open_chain_permutation_rigidity
#print axioms PC13815.OpenChainPhaseRigidity.half_cut_purity_bound
#print axioms PC13815.OpenChainPhaseRigidity.conditional_xz_collision_bound

#print axioms PC13815.GridRoutingAndCompilers.three_stage_schedule_len
#print axioms PC13815.GridRoutingAndCompilers.gridRoutingBound_le
#print axioms PC13815.GridRoutingAndCompilers.prp_phase_kickback_exact
#print axioms PC13815.GridRoutingAndCompilers.clean_linear_add_exact
#print axioms PC13815.GridRoutingAndCompilers.eight_step_parallel_commutator_clean
#print axioms PC13815.GridRoutingAndCompilers.catWorkspace_closed_form
#print axioms PC13815.GridRoutingAndCompilers.catDepth_upper_bound
#print axioms PC13815.GridRoutingAndCompilers.dirty_qubit_quantum_phase_kickback
#print axioms PC13815.GridRoutingAndCompilers.supercube_coloring_disjoint
EOF

echo "=== Prohibited token scan across Lean modules ==="
if grep -rnE '\b(sorry|admit|native_decide)\b' PC13815.lean PC13815/; then
  echo "ERROR: prohibited proof token found!" >&2
  exit 1
else
  echo "OK: 0 prohibited tokens across all Lean modules."
fi
