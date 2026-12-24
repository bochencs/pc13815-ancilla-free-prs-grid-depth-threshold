import PC13815.LightConePurity
import PC13815.OpenChainPhaseRigidity
import PC13815.GridRoutingAndCompilers

/-!
# PC-13815: Depth Threshold for Ancilla-Free Pseudorandom States on Higher-Dimensional Grids

Top-level umbrella module exporting all zero-dependency Lean 4.35.0 formal verifications:
- `PC13815.LightConePurity`:
  - `bernoulli_upper_ratio`, `three_dim_exp_bound`, `lightcone_defect_le_half_volume`
  - `cauchy_schwarz_sum_sq`, `s4_cycle_histogram_eq`
  - `haar_purity_variance_numerator_id`, `haar_purity_variance_bounds`, `swap_test_bias_cross_mul`
- `PC13815.OpenChainPhaseRigidity`:
  - `open_chain_permutation_rigidity`
  - `half_cut_purity_bound`, `conditional_xz_collision_bound`
- `PC13815.GridRoutingAndCompilers`:
  - `three_stage_schedule_len`, `gridRoutingBound_le`
  - `prp_phase_kickback_exact`
  - `clean_linear_add_exact`, `eight_step_parallel_commutator_clean`
  - `catWorkspace_closed_form`, `catDepth_upper_bound`
  - `dirty_qubit_quantum_phase_kickback`
  - `supercube_coloring_disjoint`
-/
