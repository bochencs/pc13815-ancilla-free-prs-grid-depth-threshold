# PC-13815: Unconditional $\omega((\log n)^{1/D})$ Ancilla-Free PRS Grid Depth Lower Bound and Conditional $\tilde{O}((\log n)^{1/D})$ Upper Bound from Polylog-Depth In-Place Reversible Permutations

This package establishes a partial result on **PC-13815** (posed from Arunachalam, Huang, and Sinha, `arXiv:2609.39821`, 2026), studying the depth threshold for preparing $n$-qubit pseudorandom quantum states (PRSs) on a $D$-dimensional open grid $G_{L,D} = \{0, 1, \dots, L-1\}^D$ ($n = L^D$, $D \ge 2$) from a fixed product state using keyed families of efficient, geometrically local unitary circuits with **zero ancillary qubits**:
- **Unconditionally**, every ancilla-free PRS family on $G_{L,D}$ ($D \ge 1$) requires depth $d(n) = \omega\bigl((\log n)^{1/D}\bigr)$ (Theorem 1, resolving the entry-point lower-bound question).
- **Conditionally**, the matching sub-logarithmic ancilla-free upper bound $d(n) = \tilde{O}\bigl((\log n)^{1/D}\bigr) = o(\log n)$ ($D \ge 2$) rests on a strong non-standard symmetric-cryptographic assumption: the existence of **$2^{\Omega(m)}$-quantum-secure (or $2^{\Omega(m^\delta)}$-secure with $\delta \in (1/D, 1]$) in-place reversible pseudorandom permutations of polylogarithmic depth $O((\log m)^c)$** (Theorem 2A).
- **Under standard sub-exponential LWE**, clean-register catalytic compilation achieves $d(n) = \mathrm{poly}(\log n)$ ancilla-free depth (Theorem 2B, matching the $\mathrm{poly}(\log n)$ scale of known ancilla-free constructions), and Proposition 4.3 establishes an explicit $\mathbb{F}_2$-algebraic-degree / $(2^R + 1)$-th order cube-derivative barrier ruling out $2^{\Omega(m^\delta)}$-secure irreversible PRFs of fan-in-2 `AND` depth $O(\log\log m)$. Achieving sub-logarithmic $o(\log n)$ ancilla-free PRS depth under standard LWE or one-way functions remains open.

## Main Results

1. **Theorem 1 (Unconditional Lower Bound, $\forall D \ge 1$):** Every ancilla-free range-$r$ circuit family on $G_{L,D}$ of depth $d(n) \le \frac{(2 C \log_2 n)^{1/D}}{3 D r}$ ($C > 0$ arbitrary) is distinguished from Haar-random pure states in quantum polynomial time with advantage $1 - O(2^{-n})$ using $2\lceil n^{2C+1}\rceil$ copies via parallel two-copy SWAP tests on a corner subcube of side $m = 3 D r d$, backed by the exact four-copy single-state Haar purity variance identity
   $$\mathrm{Var}_{\phi \sim \mathrm{Haar}}\bigl(\mathrm{Tr}(\rho_A(\phi)^2)\bigr) = \frac{2(d_A^2 - 1)(d_B^2 - 1)}{(N+1)^2(N+2)(N+3)} \le \frac{2}{2^{2n}}.$$
   Consequently, every ancilla-free PRS family on a $D$-dimensional grid requires $d(n) = \omega\bigl((\log n)^{1/D}\bigr)$, resolving the entry-point question on how far one-dimensional distinguishers extend to higher-dimensional grids.
2. **Theorem 2A (Conditional Sub-Logarithmic Upper Bound Assuming Polylog-Depth $2^{\Omega(m^\delta)}$-Secure In-Place Reversible Permutations, $\forall D \ge 2$):** Using remainder-absorbing unequal box partitions along a boustrophedon Hamiltonian open path (for arbitrary $L$ without periodic boundaries or divisibility constraints), open-chain birthday-subspace permutation rigidity (Lemmas 3.1–3.2), and $(2D-1)$-stage Baumslag–Annexstein nearest-neighbor SWAP routing (Lemma 4.1), **assuming $2^{\Omega(m^\delta)}$-quantum-secure ($\delta \in (0, 1]$) in-place reversible PRPs on $m$ bits of all-to-all depth $O((\log m)^c)$ and zero ancillary bits**, phase kickback $U_{r, k_r} = \Pi_{k_r}^\dagger Z_{e_r} \Pi_{k_r}$ achieves strictly ancilla-free grid depth
   $$d(n) = O\Bigl(D^2 (\log n \cdot \alpha(n))^{\frac{1}{\delta D}} (\log\log n)^c\Bigr) \qquad (\forall \alpha(n) = \omega(1)),$$
   which equals $\tilde{O}\bigl((\log n)^{1/D}\bigr) = o(\log n)$ at $\delta = 1$ (and remains $o(\log n)$ for all $\delta \in (1/D, 1]$).
3. **Remark 3.3, Lemma 4.2, Proposition 4.3 & Theorem 2B (Dual Necessity of $b = \omega(\log n)$, Catalytic Compiler, $\mathbb{F}_2$-Degree Barrier, and $\mathrm{poly}(\log n)$ Depth under Standard Sub-Exponential LWE):** Establishes the dual information-theoretic necessity of $b = \omega(\log n)$ against both half-system Hamiltonian-cut SWAP tests and single-site $X$ / neighborhood-$Z$ conditional pure-state collision tests; constructs an unconditional zero-clean-ancilla 8-step parallel Toffoli commutator compiler + 4-step 1-dirty-qubit quantum phase kickback (Lemma 4.2) and proves the $\mathbb{F}_2$-degree $\le 2^R$ / $(2^R + 1)$-th order derivative distinguisher showing why no `AND`-depth-$R$ family with $2^R = o(m^\delta)$ can be $2^{\Omega(m^\delta)}$-PRF-secure (Proposition 4.3); and gives a direct $\mathrm{poly}(\log n)$-depth clean-register compilation under standard sub-exponential LWE alone (Theorem 2B).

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
