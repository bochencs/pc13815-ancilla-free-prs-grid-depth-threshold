# PC-13815: Depth Threshold for Ancilla-Free Pseudorandom States on Higher-Dimensional Grids

This package provides a complete, two-sided mathematical resolution of **PC-13815** (posed from Arunachalam, Huang, and Sinha, `arXiv:2609.39821`, 2026), determining the depth threshold for preparing $n$-qubit pseudorandom quantum states (PRSs) on a $D$-dimensional open grid $G_{L,D} = \{0, 1, \dots, L-1\}^D$ ($n = L^D$, $D \ge 2$) from a fixed product state using keyed families of efficient, geometrically local unitary circuits with **zero ancillary qubits**.

## Main Results

1. **Theorem 1 (Unconditional Lower Bound, $\forall D \ge 1$):** Every ancilla-free range-$r$ circuit family on $G_{L,D}$ of depth $d(n) \le \frac{(2 C \log_2 n)^{1/D}}{3 D r}$ ($C > 0$ arbitrary) is distinguished from Haar-random pure states in quantum polynomial time with advantage $1 - O(2^{-n})$ using $2\lceil n^{2C+1}\rceil$ copies via parallel two-copy SWAP tests on a corner subcube of side $m = 3 D r d$, backed by the exact four-copy single-state Haar purity variance identity
   $$\mathrm{Var}_{\phi \sim \mathrm{Haar}}\bigl(\mathrm{Tr}(\rho_A(\phi)^2)\bigr) = \frac{2(d_A^2 - 1)(d_B^2 - 1)}{(N+1)^2(N+2)(N+3)} \le \frac{2}{2^{2n}}.$$
   Consequently, every ancilla-free PRS family on a $D$-dimensional grid requires $d(n) = \omega\bigl((\log n)^{1/D}\bigr)$, resolving the entry-point question on how far one-dimensional distinguishers extend to higher-dimensional grids.
2. **Theorems 2A & 2B (Sub-Logarithmic Upper Bounds, $\forall D \ge 2$):** Not all $O(\log n)$-depth ancilla-free families are distinguishable in dimensions $D \ge 2$ (refuting the heuristic expectation in `arXiv:2609.39821` that $\omega(\log n)$ might remain the ancilla-free threshold in higher dimensions). Using remainder-absorbing unequal box partitions along a boustrophedon Hamiltonian open path (for arbitrary $L$ without periodic boundaries or divisibility constraints), open-chain birthday-subspace permutation rigidity, and $(2D-1)$-stage Baumslag–Annexstein nearest-neighbor SWAP routing:
   - **Theorem 2A (In-Place Reversible Post-Quantum Permutations, Zero Dirty Workspace):** Under $2^{\Omega(m^\delta)}$-quantum-secure ($\delta \in (0, 1]$) in-place reversible PRPs of all-to-all depth $O((\log m)^c)$, phase kickback $U_{f_k} = \Pi_k^\dagger Z_1 \Pi_k$ achieves strictly ancilla-free depth $O\bigl(D^2 (\log n \cdot \alpha(n))^{\frac{1}{\delta D}} (\log\log n)^c\bigr)$, which equals $\tilde{O}\bigl((\log n)^{1/D}\bigr) = o(\log n)$ at standard exponential security $\delta = 1$ (and remains $o(\log n)$ for all $\delta > 1/D$).
   - **Theorem 2B (Zero-Clean-Ancilla Parallel Catalytic Compiler for Irreversible Shallow PRFs):** For irreversible post-quantum Boolean PRFs of width $m(\log m)^{c_1}$, `AND`-depth $c_2 \log_2 \log_2 m$, and $\mathbb{F}_2$-linear CNOT depth $(\log m)^{c_3}$, an 8-step DAG-wide parallel Toffoli commutator compiler + 4-step single-dirty-qubit quantum phase kickback scheduled across sleeping boxes via modulo-$(2 R_{\mathrm{cat}}(b) + 1)$ grid coloring achieves strictly ancilla-free depth $(\log n)^{1/D} \cdot \mathrm{poly}(\log\log n) = o(\log n)$ for all $D \ge 2$.
3. **Remark 3.3 & Theorem 2C:** Establishes the dual information-theoretic necessity of $b = \omega(\log n)$ against both half-system Hamiltonian-cut SWAP tests and single-site $X$ / neighborhood-$Z$ conditional pure-state collision tests, and gives a direct $\mathrm{poly}(\log n)$-depth clean-register compilation under standard sub-exponential LWE alone along with the exact catalytic space-depth threshold criterion.

## Verification Commands

1. **Standalone Python 3 standard-library verification (6 positive suites P1–P6 + 6 negative tamper controls N1–N6):**
   ```bash
   python3 -I -B -W error verify_pc13815.py
   ```
2. **Standalone zero-dependency Lean 4.35.0 build, 20 `#print axioms` checks, and prohibited-token scan:**
   ```bash
   ./check_lean.sh
   ```

## Scope of Formal and Computational Verification

- **Lean 4.35.0 (`lean/PC13815.lean` and `lean/PC13815/*.lean`, zero external dependencies, `-DwarningAsError=true`, `0 sorry`, `0 native_decide`, standard axioms only):**
  - `LightConePurity.lean`: Universal exponential bound $(M-k)(M+1)^k \le M^{k+1}$, $D$-dimensional light-cone volume defect $2((3Drd+rd)^D - (3Drd)^D) \le (3Drd)^D$, finite-spectrum Cauchy–Schwarz purity floor, exact 24-element $S_4$ cycle-pair histogram (`by decide`), universal polynomial factorization and $2/N^2$ bound for 4-copy Haar purity variance, and cleared-denominator SWAP-test acceptance bias bound.
  - `OpenChainPhaseRigidity.lean`: Dependent-alphabet non-periodic open-chain global permutation rigidity theorem `open_chain_permutation_rigidity`, half-system Hamiltonian-cut exact purity bounds (`half_cut_purity_bound`), and single-site $X$ / neighborhood-$Z$ conditional collision bounds (`conditional_xz_collision_bound`).
  - `GridRoutingAndCompilers.lean`: Baumslag–Annexstein $(2D-1)$-stage Cartesian routing recurrence `gridRoutingBound_le`, zero-ancilla PRP phase kickback `prp_phase_kickback_exact`, 3-step clean linear conjugation `clean_linear_add_exact`, universal 8-step parallel Toffoli commutator `eight_step_parallel_commutator_clean`, inductive catalytic workspace/depth formulas, exact 4-step 1-dirty-qubit quantum phase kickback `dirty_qubit_quantum_phase_kickback`, and modulo-$(2 R_{\mathrm{cat}} + 1)$ super-cube coloring disjointness `supercube_coloring_disjoint`.
- **Prose & Asymptotic Complexity Reductions (`PROOF.md` / `paper/main.pdf`):** Standard cryptographic hybrid reductions from post-quantum PRP/PRF/LWE assumptions, Hoeffding tail bounds across $T$ independent SWAP trials, and König regular bipartite edge-coloring construction (independently verified algorithmically in `verify_pc13815.py`).

## Package Manifest

| Path | Description |
| :--- | :--- |
| `PROOF.md` | Complete self-contained mathematical proof (Sections 1–5) |
| `paper/main.tex` | Publication-formatted LaTeX manuscript matching `PROOF.md` |
| `paper/main.pdf` | Compiled PDF (zero LaTeX warnings, zero overfull/underfull boxes, stripped dates and metadata) |
| `verify_pc13815.py` | Pure Python 3 stdlib verifier (Suites P1–P6 and negative controls N1–N6) |
| `check_output.txt` | Recorded output of `python3 -I -B -W error verify_pc13815.py` |
| `lean/PC13815.lean` | Umbrella Lean 4.35.0 module and submodules `lean/PC13815/*.lean` |
| `check_lean.sh` | Clean Lean 4.35.0 build, `#print axioms` audit, and token scan script |
| `lean_verification.log` | Recorded output of `./check_lean.sh` |
| `AI_TRAJECTORY.md`, `trace/session_trace.jsonl` | Sanitized chronological AI trajectory |
