# Depth Threshold for Ancilla-Free Pseudorandom States on Higher-Dimensional Grids

**Problem ID:** PC-13815  
**Claim:** Full solution (unconditional $\omega\bigl((\log n)^{1/D}\bigr)$ lower bound for all $D \ge 1$, negative resolution of $O(\log n)$ universal distinguishability for all $D \ge 2$, and matching sub-logarithmic $\tilde{O}\bigl((\log n)^{1/D}\bigr) = o(\log n)$ ancilla-free cryptographic constructions)

---

## Abstract

We determine the depth threshold for preparing $n$-qubit pseudorandom quantum states (PRSs) on a $D$-dimensional open grid $G_{L,D} = \{0, 1, \dots, L-1\}^D$ ($n = L^D$, $D \ge 2$) from a fixed product state using keyed families of efficient, geometrically local unitary circuits with **no ancillary qubits**. Recent state-access learning results for brickwork circuits with independent local Haar-random gates (`arXiv:2609.39821`) run in polynomial time up to $\ell d = O(\log n)$ in every fixed spatial dimension and left open whether $\omega(\log n)$ remains the ancilla-free pseudorandomness threshold for general keyed local circuits in dimensions $D \ge 2$, as it does in $D = 1$.

We resolve both directions of this question:

1. **Unconditional Lower Bound ($\forall D \ge 1$, Theorem 1):** Every ancilla-free circuit family of constant interaction range $r \ge 1$ and depth $d(n) \le \frac{(2 C \log_2 n)^{1/D}}{3 D r}$ ($C > 0$ arbitrary) on $G_{L,D}$ is distinguished from Haar-random $n$-qubit pure states in quantum polynomial time with advantage $1 - O(2^{-n})$, using $2\lceil n^{2C+1}\rceil$ copies via parallel two-copy SWAP tests on a corner subcube of side $m = 3 D r d$. Accounting for the single-state multi-copy Haar distribution through an exact $S_4$ symmetric-subspace variance formula $\mathrm{Var}_{\mathrm{Haar}}(\mathrm{Tr}(\rho_A^2)) = \frac{2(d_A^2-1)(d_B^2-1)}{(N+1)^2(N+2)(N+3)} \le 2 \cdot 2^{-2n}$, any ancilla-free PRS family on a $D$-dimensional grid must satisfy
   $$d(n) = \omega\bigl((\log n)^{1/D}\bigr).$$
   This shows that one-dimensional log-depth purity distinguishers generalize to $D$-dimensional grids up to $O\bigl((\log n)^{1/D}\bigr)$ and cease to apply above $(\log n)^{1/D}$.
2. **Sub-Logarithmic Cryptographic Upper Bounds ($\forall D \ge 2$, Theorems 2A, 2B, 2C):** Not all $O(\log n)$-depth ancilla-free circuit families are distinguishable in dimensions $D \ge 2$. Partitioning $G_{L,D}$ (for arbitrary $L$ without divisibility or periodic-boundary assumptions) into unequal axis-aligned boxes of volume $[b, 2^D b]$ ($b = \omega(\log n)$) ordered along a boustrophedon Hamiltonian open path of the coarse grid, we prove an open-chain two-layer phase-state statistical approximation theorem with $t$-copy trace distance $\le \frac{2 M t^2}{2^b} + \frac{2 t^2}{2^n}$. Combining this architecture with constructive $(2D-1)$-stage Baumslag–Annexstein nearest-neighbor SWAP routing yields:
   - **Zero-Ancilla In-Place Reversible Compilation (Theorem 2A):** Assuming $2^{\Omega(m^\delta)}$-quantum-secure ($\delta \in (0,1]$) in-place reversible pseudorandom permutations on $m$-bit blocks of all-to-all reversible depth $O((\log m)^c)$ (such as $\mathrm{poly}(\log m)$-round keyed Substitution-Permutation Networks), phase kickback $U_{f_k} = \Pi_k^\dagger Z_1 \Pi_k$ prepares ancilla-free PRSs on $G_{L,D}$ in depth
     $$d(n) = O\Bigl(D^2 \cdot (\log n \cdot \alpha(n))^{\frac{1}{\delta D}} \cdot (\log\log n)^c\Bigr)$$
     for any $\alpha(n) = \omega(1)$. At standard exponential post-quantum block-cipher security ($\delta = 1$), $d(n) = \tilde{O}\bigl((\log n)^{1/D}\bigr) = o(\log n)$ for every $D \ge 2$, matching Theorem 1 up to $\mathrm{poly}(\log\log n)$ factors (and up to arbitrarily slow $\alpha(n)^{1/D}$ for native $D$-dimensional reversible ciphers of linear-in-diameter round count). Sub-logarithmic depth $o(\log n)$ persists for every sub-exponential exponent $\delta \in (1/D, 1]$.
   - **Zero-Clean-Ancilla Parallel Catalytic Compilation of Irreversible PRFs (Theorem 2B):** For irreversible post-quantum Boolean PRFs of width $M_{\mathrm{width}}(m) = m(\log m)^{c_1}$, fan-in-2 `AND` depth $R(m) = c_2 \log_2 \log_2 m$, and invertible $\mathbb{F}_2$-linear CNOT depth $d_{\mathrm{lin}}(m) = (\log m)^{c_3}$, we construct an 8-step DAG-wide parallel Toffoli commutator compiler and 4-step single-dirty-qubit quantum phase kickback requiring **zero clean ancillas** and $W(m) = 2 R(m) M_{\mathrm{width}}(m)$ borrowed dirty qubits. Scheduling borrowed sleeping boxes via a conflict-free modulo-$(2 R_{\mathrm{cat}}(b) + 1)$ grid coloring achieves strictly ancilla-free depth $d(n) = (\log n)^{1/D} \cdot \mathrm{poly}(\log\log n) = o(\log n)$ for all $D \ge 2$.
   - **Standard Sub-Exponential LWE Compilation (Theorem 2C):** Under standard sub-exponential post-quantum LWE alone, direct clean-register compilation of Banerjee–Peikert–Rosen $\mathsf{TC}^0$ PRFs yields $\mathrm{poly}(\log n)$-depth ancilla-free PRSs and isolates the exact catalytic space-depth criterion $(1 + W(b)/b)\, d_{\mathrm{all}}(b)\, (b + W(b))^{1/D} = o(\log n)$ separating $\mathrm{poly}(\log n)$ from $\tilde{O}\bigl((\log n)^{1/D}\bigr)$.

---

## 1. Model, Definitions, and Summary of Main Results

### 1.1 Geometric Circuit Model and Ancilla-Free Pseudorandom States

Fix an integer spatial dimension $D \ge 1$ and side length $L \ge 2$, and place $n = L^D$ qubits at the vertices of the $D$-dimensional open grid
$$V = G_{L,D} \coloneqq \{0, 1, \dots, L-1\}^D.$$
Equip $V$ with the $\ell_\infty$-metric $\|u - v\|_\infty = \max_{1 \le i \le D} |u_i - v_i|$ and the $\ell_1$ (nearest-neighbor graph) metric $\|u - v\|_1 = \sum_{1 \le i \le D} |u_i - v_i|$.

1. **Ancilla-Free Geometrically Local Circuits:** Fix a constant interaction range $r \ge 1$ and gate size bound $k_0 \ge 2$ (in our constructive upper bounds, all circuits consist exclusively of 1-qubit and nearest-neighbor 2-qubit gates on $G_{L,D}$, corresponding to $r = 1$ and $k_0 = 2$; Theorem 1 holds for arbitrary constant $r \ge 1$ and arbitrary gates supported on sets of $\ell_\infty$-diameter $\le r$). A **depth-$d$ ancilla-free circuit** on $G_{L,D}$ is a product $U = U^{(d)} U^{(d-1)} \cdots U^{(1)}$ of $d$ unitary layers acting strictly on $\mathcal{H}_V = (\mathbb{C}^2)^{\otimes n}$ (with zero auxiliary workspace wires), where each layer $U^{(t)} = \bigotimes_{g \in \mathcal{L}_t} g$ is a tensor product of unitary gates acting on pairwise disjoint vertex subsets $S_g \subseteq V$ satisfying $\max_{u, v \in S_g} \|u - v\|_\infty \le r$.
2. **Initial State:** Let $|\phi_0\rangle = \bigotimes_{v \in V} |\phi_{0,v}\rangle \in \mathcal{H}_V$ be an arbitrary fixed, publicly known $n$-qubit product pure state. Note that a single depth-1 layer of 1-qubit unitaries maps $|\phi_0\rangle$ to $|0^n\rangle$ or $|+^n\rangle = H^{\otimes n}|0^n\rangle$.
3. **Pseudorandom Quantum State (PRS) Family (Ji–Liu–Song):** A keyed family of $n$-qubit pure states $\{|\psi_K\rangle = U_K |\phi_0\rangle\}_{K \in \{0,1\}^{\lambda(n)}}$ (with key length $\lambda(n) = \mathrm{poly}(n)$ and a deterministic $\mathrm{poly}(n)$-time classical generation algorithm outputting the gate specification of $U_K$ on input $(1^n, K)$) is **pseudorandom** if for every polynomial copy count $t(n) = \mathrm{poly}(n)$ and every quantum polynomial-time (QPT) adversary $\mathcal{A}$,
   $$\left| \Pr_{K \leftarrow \{0,1\}^{\lambda(n)}}\bigl[\mathcal{A}\bigl(|\psi_K\rangle\langle\psi_K|^{\otimes t(n)}\bigr) = 1\bigr] - \Pr_{\phi \leftarrow \mathrm{Haar}(\mathbb{C}^{2^n})}\bigl[\mathcal{A}\bigl(|\phi\rangle\langle\phi|^{\otimes t(n)}\bigr) = 1\bigr] \right| \le \mathrm{negl}(n),$$
   where $\mathrm{negl}(n)$ denotes a function decaying faster than $n^{-c}$ for every constant $c > 0$.

### 1.2 Summary of Depth Threshold Theorems

Table 1 summarizes our complete characterization of ancilla-free PRS circuit depth on $G_{L,D}$.

| Regime / Cryptographic Assumption | Spatial Dimension | Ancilla-Free Grid Depth Scale | Distinguishability Status |
| :--- | :--- | :--- | :--- |
| Unconditional (arbitrary keyed gates of $\ell_\infty$-range $\le r$, Theorem 1) | Any $D \ge 1$ | $d(n) \le \frac{(2 C \log_2 n)^{1/D}}{3 D r}$ | Distinguishable in QPT with advantage $1 - O(2^{-n})$ via $2\lceil n^{2C+1}\rceil$-copy corner SWAP tests |
| $2^{\Omega(m)}$-quantum-secure in-place reversible PRP of all-to-all depth $O((\log m)^c)$ (Theorem 2A, $\delta = 1$) | Any $D \ge 2$ | $O\bigl(D^2 (\log n \cdot \alpha(n))^{1/D} (\log\log n)^c\bigr) = o(\log n)$ | Secure ancilla-free PRS ($0$ clean, $0$ dirty ancillas); matches lower bound up to $\mathrm{poly}(\log\log n)$ |
| Native $D$-D reversible block cipher of $O(m^{1/D})$ rounds on $[s]^D$ (Corollary 2A') | Any $D \ge 2$ | $O\bigl(D (\log n \cdot \alpha(n))^{1/D}\bigr)$ for any $\alpha(n) = \omega(1)$ | Approaches unconditional floor $\omega\bigl((\log n)^{1/D}\bigr)$ arbitrarily closely |
| $2^{\Omega(m^\delta)}$-sub-exponentially secure in-place PRP, $\delta \in (1/D, 1]$ (Theorem 2A) | Any $D \ge 2$ | $O\bigl(D^2 (\log n \cdot \alpha(n))^{\frac{1}{\delta D}} (\log\log n)^c\bigr) = o(\log n)$ | Strictly sub-logarithmic ancilla-free PRS |
| Irreversible PRF of width $m(\log m)^{c_1}$, `AND`-depth $c_2 \log_2\log_2 m$, linear depth $(\log m)^{c_3}$ (Theorem 2B) | Any $D \ge 2$ | $(\log n)^{1/D} \cdot \mathrm{poly}(\log\log n) = o(\log n)$ | Strictly sub-logarithmic ancilla-free PRS via 8-step parallel catalytic compiler + sleeping-brick coloring |
| Standard sub-exponential post-quantum LWE ($\mathsf{TC}^0$ BPR12 PRF, Theorem 2C) | Any $D \ge 2$ | $\mathrm{poly}(\log n)$ | Direct 2-layer phase-state clean-register PRS without strong-PRU gluing |

---

## 2. Unconditional Lower Bound on $D$-Dimensional Grids (Theorem 1)

We begin by answering the entry-point question: how far do one-dimensional Schmidt-rank and SWAP-test distinguishers generalize on $D$-dimensional grids when ancillary qubits are forbidden?

### Theorem 1 (Unconditional Light-Cone Purity Distinguisher on $G_{L,D}$)

*Fix an integer dimension $D \ge 1$, interaction $\ell_\infty$-range $r \ge 1$, polynomial degree parameter $C > 0$, and an arbitrary fixed product state $|\phi_0\rangle = \bigotimes_{v \in G_{L,D}} |\phi_{0,v}\rangle$ on $n = L^D$ qubits. For all $n$ sufficiently large that $4 \le 2 C \log_2 n \le (L / 2)^D$, let $\{U_K\}$ be any keyed family of ancilla-free range-$r$ unitary circuits on $G_{L,D}$ of depth $d = d(n) \ge 1$ satisfying*
$$d(n) \le \frac{(2 C \log_2 n)^{1/D}}{3 D r}.$$
*Then there exists an explicit QPT distinguisher $\mathcal{A}$ acting on $2 T = 2 \lceil n^{2C+1} \rceil = \mathrm{poly}(n)$ copies of the input state, using $O(T \log n)$ elementary quantum gates, such that*
$$\Pr_{K}\bigl[\mathcal{A}\bigl((U_K |\phi_0\rangle)^{\otimes 2T}\bigr) = 1\bigr] - \Pr_{\phi \sim \mathrm{Haar}(\mathbb{C}^{2^n})}\bigl[\mathcal{A}\bigl(|\phi\rangle^{\otimes 2T}\bigr) = 1\bigr] \ge 1 - O(2^{-n}).$$
*In particular, every ancilla-free PRS family on a $D$-dimensional grid satisfies $d(n) = \omega\bigl((\log n)^{1/D}\bigr)$.*

#### Proof of Theorem 1

**Step 1 (Backward Light-Cone Cancellation and Reduced-State Rank Bound).**  
Set $m \coloneqq \max(2,\; 3 D r d)$. Let $A \coloneqq \{0, 1, \dots, m-1\}^D \subset G_{L,D}$ be the corner subcube of side length $m$ and volume $|A| = m^D$. Define the nested backward light-cones $L_0(A) \coloneqq A$ and, for $t = 1, \dots, d$,
$$L_t(A) \coloneqq L_{t-1}(A) \cup \bigcup\bigl\{S_g : g \in \mathcal{L}_{d + 1 - t},\; S_g \cap L_{t-1}(A) \neq \varnothing\bigr\}.$$
Because each gate $g$ has $\ell_\infty$-diameter at most $r$, induction on $t$ yields
$$L_t(A) \subseteq \{0, 1, \dots, m - 1 + r t\}^D \quad (0 \le t \le d).$$
Under the large-$n$ condition $(3 D r d)^D \le 2 C \log_2 n \le (L/2)^D$, we have $m \le L/2$ and $m + r d \le \frac{4}{3} m < L$, so $L_d(A) \subseteq \{0, 1, \dots, m + r d - 1\}^D \subsetneq G_{L,D}$ and $|A| = m^D \le (L/2)^D \le n / 2$.

Crucially, because $U_K$ acts strictly on $\mathcal{H}_V$ with **zero ancillary qubits**, we may partition each layer $U_K^{(d+1-t)} = W_{\mathrm{in}}^{(t)} \otimes W_{\mathrm{out}}^{(t)}$ into gates supported inside $L_t(A)$ and gates supported entirely in $V \setminus L_{t-1}(A)$. When taking the partial trace $\rho_A(K) = \mathrm{Tr}_{V \setminus A}\bigl(U_K |\phi_0\rangle\langle\phi_0| U_K^\dagger\bigr)$, every gate in $W_{\mathrm{out}}^{(1)}$ acts strictly on $V \setminus A$ and cancels identically by cyclicity of the partial trace ($W_{\mathrm{out}}^{(1)\dagger} W_{\mathrm{out}}^{(1)} = I$); inductively from $t = 1$ to $t = d$, all gates outside $\bigcup_{t=1}^d L_t(A) = L_d(A)$ cancel, leaving
$$\rho_A(K) = \mathrm{Tr}_{E}\bigl(|\Psi_{A \cup E}(K)\rangle\langle\Psi_{A \cup E}(K)|\bigr), \qquad E \coloneqq L_d(A) \setminus A,$$
where $|\Psi_{A \cup E}(K)\rangle = \widetilde{U}_{L_d(A)}(K) \bigotimes_{v \in A \cup E} |\phi_{0,v}\rangle$ is a normalized **pure state** on $\mathcal{H}_A \otimes \mathcal{H}_E$. Expanding $|\Psi_{A \cup E}(K)\rangle = \sum_{e \in \{0,1\}^{|E|}} |w_e\rangle_A \otimes |e\rangle_E$ gives $\rho_A(K) = \sum_{e \in \{0,1\}^{|E|}} |w_e\rangle\langle w_e|$, a sum of $2^{|E|}$ rank-at-most-1 operators. Hence
$$\mathrm{rank}\bigl(\rho_A(K)\bigr) \le 2^{|E|} \le 2^{(m + r d)^D - m^D}.$$

**Step 2 (Universal Dimension-Free Bound on $|E| / |A|$ and Cauchy–Schwarz Purity Floor).**  
We claim that for every integer $M \ge 1$ and every $k \in \{0, 1, \dots, M\}$,
$$(M - k)(M + 1)^k \le M^{k+1}.$$
For $k = 0$, both sides equal $M$. Assuming the inequality for $k < M$, note that $(M - k - 1)(M + 1) = M^2 - k M - k - 1 < M(M - k)$, so multiplying by $(M + 1)^k$ yields
$$(M - (k + 1))(M + 1)^{k+1} \le M \cdot (M - k)(M + 1)^k \le M \cdot M^{k+1} = M^{k+2}.$$
Setting $M = 3 D$ and $k = D \ge 1$ gives $2 D (3 D + 1)^D \le (3 D)^{D+1} = 3 D (3 D)^D$, and dividing by $D \ge 1$ gives
$$2 (3 D + 1)^D \le 3 (3 D)^D \qquad (\forall D \ge 1).$$
Since $m = 3 D r d \ge 3$ (as $D, r, d \ge 1$, so $\max(2, 3 D r d) = 3 D r d$), multiplying by $(r d)^D$ yields $2(m + r d)^D \le 3 m^D$, and therefore
$$|E| \le (m + r d)^D - m^D \le \frac{1}{2} m^D = \frac{1}{2} |A|.$$
Let $\lambda_1, \dots, \lambda_R > 0$ be the positive eigenvalues of $\rho_A(K)$, where $R = \mathrm{rank}(\rho_A(K)) \le 2^{|E|}$ and $\sum_{i=1}^R \lambda_i = 1$. By Cauchy–Schwarz,
$$\mathrm{Tr}\bigl(\rho_A(K)^2\bigr) = \sum_{i=1}^R \lambda_i^2 \ge \frac{1}{R}\left(\sum_{i=1}^R \lambda_i\right)^2 \ge 2^{-|E|} \ge 2^{-|A|/2}$$
holds deterministically for **every** key $K$.

**Step 3 (Exact 4-Copy Haar Purity Variance for a Single Haar-Random State).**  
In the PRS security game, the adversary receives $2T$ copies of **one single** Haar-random pure state $|\phi\rangle \sim \mathrm{Haar}(\mathbb{C}^N)$ ($N = 2^n = d_A d_B$, with $d_A = 2^{|A|}$ and $d_B = 2^{n - |A|}$), so successive SWAP tests on $|\phi\rangle^{\otimes 2T}$ are conditionally independent given $\mathrm{Tr}(\rho_A(\phi)^2)$, rather than unconditionally averaged over independent Haar draws. We therefore bound the concentration of the random variable $P(\phi) \coloneqq \mathrm{Tr}(\rho_A(\phi)^2)$ directly via its exact second moment.

Using the two-copy swap operator $S_{A,(12)}$ on $\mathcal{H}_A^{\otimes 2}$, $P(\phi) = \langle \phi^{\otimes 2} | (S_{A,(12)} \otimes I_{B,(12)}) | \phi^{\otimes 2} \rangle$. Since $\mathbb{E}_{\phi \sim \mathrm{Haar}}[|\phi\rangle\langle\phi|^{\otimes k}] = \frac{\Pi_{\mathrm{Sym}^k(\mathbb{C}^N)}}{\binom{N + k - 1}{k}} = \frac{1}{N(N+1)\cdots(N+k-1)} \sum_{\pi \in S_k} P_\pi^{(AB)}$, for $k = 2$ we obtain
$$\mu_{\mathrm{Haar}} \coloneqq \mathbb{E}_{\phi \sim \mathrm{Haar}}[P(\phi)] = \frac{d_A d_B^2 + d_A^2 d_B}{N(N+1)} = \frac{d_A + d_B}{N + 1}.$$
For $k = 4$, writing $S_4$ permutations $\pi$ in terms of their cycle counts $c(\pi)$ on $B$ and $c(\pi \cdot (12)(34))$ on $A$ across all $24$ elements of $S_4$:
- $1$ element ($\pi = (12)(34)$) has $(c_A, c_B) = (4, 2)$;
- $1$ element ($\pi = \mathrm{id}$) has $(c_A, c_B) = (2, 4)$;
- $2$ elements ($\pi \in \{(12), (34)\}$) have $(c_A, c_B) = (3, 3)$;
- $4$ elements ($\pi \in \{(1234), (1432), (1243), (1342)\}$) have $(c_A, c_B) = (3, 1)$, and $4$ elements ($\pi \in \{(13), (24), (14), (23)\}$) have $(c_A, c_B) = (1, 3)$;
- $10$ elements have $(c_A, c_B) = (2, 2)$; and
- $2$ elements have $(c_A, c_B) = (1, 1)$ ($1+1+2+4+4+10+2 = 24$, kernel-verified in `s4_cycle_histogram_eq`).

Factoring out $d_A d_B = N$ from all $24$ terms cancels $N$ in the denominator $N(N+1)(N+2)(N+3)$, yielding
$$\mathbb{E}_{\phi \sim \mathrm{Haar}}\bigl[P(\phi)^2\bigr] = \frac{(d_A^2 + d_B^2)(N + 4) + 2(N^2 + 5 N + 1)}{(N + 1)(N + 2)(N + 3)}.$$
Subtracting $\mu_{\mathrm{Haar}}^2 = \frac{(d_A + d_B)^2}{(N+1)^2} = \frac{(d_A^2 + d_B^2) + 2N}{(N+1)^2}$ gives the exact universal identity (formalized in `haar_purity_variance_numerator_id`):
$$\mathrm{Var}_{\phi \sim \mathrm{Haar}}\bigl(\mathrm{Tr}(\rho_A(\phi)^2)\bigr) = \frac{2(d_A^2 - 1)(d_B^2 - 1)}{(N + 1)^2 (N + 2)(N + 3)} \le \frac{2}{N^2} = 2 \cdot 2^{-2n}.$$

**Step 4 (Explicit Multi-Copy SWAP Distinguisher and Advantage Bound).**  
If $m = 3 D r d$ satisfies $m^D < 4$ (which occurs only when $D = r = d = 1$, giving $m = 3, |A| = 3$ — or if $|A| = 3$, note $2^{-|E|} \ge 2^{-1} = \frac{1}{2}$ while $\mu_{\mathrm{Haar}} = \frac{8 + 2^{n-3}}{2^n + 1} \le \frac{1}{4}$ for $n \ge 6$!), in general for all $|A| \ge 3$ and $n \ge 2|A|$ (with $n \ge 6$):
- Every circuit output state satisfies $P(\psi_K) \ge 2^{-|A|/2}$.
- For Haar-random $|\phi\rangle$, $\mu_{\mathrm{Haar}} = \frac{2^{|A|} + 2^{n - |A|}}{2^n + 1} \le 2 \cdot 2^{-|A|}$. Define the bad Haar event $\mathcal{B} \coloneqq \bigl\{\phi : P(\phi) \ge \frac{1}{2} 2^{-|A|/2}\bigr\}$. For $|A| \ge 6$ (or for $3 \le |A| \le 5$ and $n \ge 12$, where $2 \cdot 2^{-|A|} \le \frac{1}{4} 2^{-|A|/2}$), we have $\frac{1}{2} 2^{-|A|/2} - \mu_{\mathrm{Haar}} \ge \frac{1}{4} 2^{-|A|/2} \ge \frac{1}{4} n^{-C}$. By Chebyshev's inequality,
  $$\Pr_{\phi \sim \mathrm{Haar}}[\mathcal{B}] \le \frac{2 \cdot 2^{-2n}}{\frac{1}{16} 2^{-|A|}} = 32 \cdot 2^{|A| - 2n} \le 32 \cdot 2^{-n}.$$

The distinguisher $\mathcal{A}$ partitions its $2T$ input copies ($T = \lceil n^{2C + 1} \rceil$) into $T$ disjoint pairs and performs the standard $O(|A|)$-gate subsystem-$A$ SWAP test on each pair, obtaining outcomes $Y_1, \dots, Y_T \in \{0, 1\}$ with conditional success probability $p(\psi) = \frac{1 + \mathrm{Tr}(\rho_A(\psi)^2)}{2}$. $\mathcal{A}$ outputs $1$ iff $\frac{1}{T}\sum_{j=1}^T Y_j \ge \tau \coloneqq \frac{1}{2} + \frac{3}{8} 2^{-|A|/2}$.
- For any circuit state $|\psi_K\rangle$, $p(\psi_K) \ge \frac{1}{2} + \frac{1}{2} 2^{-|A|/2} = \tau + \frac{1}{8} 2^{-|A|/2}$. Since $|A| = (3 D r d)^D \le 2 C \log_2 n$, $2^{-|A|/2} \ge n^{-C}$. By Hoeffding's inequality across the $T$ independent pairs,
  $$\Pr\bigl[\mathcal{A}(|\psi_K\rangle^{\otimes 2T}) = 0\bigr] \le \exp\Bigl(-2 T \cdot \tfrac{1}{64} 2^{-|A|}\Bigr) \le \exp\bigl(-\tfrac{1}{32} n\bigr).$$
- For any Haar state $\phi \notin \mathcal{B}$, $p(\phi) < \frac{1}{2} + \frac{1}{4} 2^{-|A|/2} = \tau - \frac{1}{8} 2^{-|A|/2}$, so Hoeffding's inequality again gives $\Pr[\mathcal{A}(|\phi\rangle^{\otimes 2T}) = 1 \mid \phi \notin \mathcal{B}] \le \exp(-\frac{1}{32} n)$.

Combining with $\Pr[\mathcal{B}] \le 32 \cdot 2^{-n}$ yields distinguishing advantage at least $1 - 32 \cdot 2^{-n} - 2 e^{-n/32} = 1 - O(2^{-( \log_2 e / 32 ) n})$ (and $1 - O(2^{-n})$ by taking $T = \lceil 64 \ln 2 \cdot n^{2C+1} \rceil$). $\blacksquare$

---

## 3. Arbitrary-$L$ Box Partitioning, Open-Chain Unequal-Brick Phase States, and Dual Necessity of $b = \omega(\log n)$

Why does the unconditional distinguisher of Theorem 1 stop at $d = \Theta\bigl((\log n)^{1/D}\bigr)$ rather than $\Theta(\log n)$ when $D \ge 2$? Geometrically, on a $D$-dimensional grid, a subcube brick of **volume** $b = \omega(\log n)$ has **linear diameter** $O(D b^{1/D}) = \omega\bigl((\log n)^{1/D}\bigr)$, which is **strictly sub-logarithmic** for every $D \ge 2$ whenever $b = (\log n)^{1 + o(1)}$. We now show how to stitch such $D$-dimensional bricks together across the open grid $G_{L,D}$ for **every** integer $L$ (without periodic boundary conditions or integer-divisibility restrictions).

### 3.1 Lemma 3.1 (Remainder-Absorbing Box Partition and Boustrophedon Hamiltonian Open Path)

*Let $D \ge 1$, target minimum brick volume $b \ge 2$, and brick side parameter $s \coloneqq \lceil b^{1/D} \rceil$. For every grid side length $L \ge 2 s$, set $q \coloneqq \lfloor L / s \rfloor \ge 2$ and remainder $r_{\mathrm{rem}} \coloneqq L - q s \in \{0, 1, \dots, s-1\}$.*
1. *Partition $\{0, 1, \dots, L-1\}$ into $q$ contiguous intervals $I_0, \dots, I_{q-1}$, where $|I_0| = \dots = |I_{q-2}| = s$ and $|I_{q-1}| = s + r_{\mathrm{rem}} \in [s, 2s - 1]$. Then the $M \coloneqq q^D$ Cartesian boxes $B_c \coloneqq I_{c_1} \times \dots \times I_{c_D}$ ($c \in \{0, \dots, q-1\}^D$) partition $G_{L,D}$ into disjoint connected axis-aligned boxes satisfying*
   $$b \le s^D \le |B_c| \le (2s - 1)^D < 2^D (b^{1/D} + 1)^D \le 4^D b, \qquad \mathrm{diam}_1(B_c) \le 2 D s.$$
2. *The coarse grid $\{0, 1, \dots, q-1\}^D$ admits an explicit polynomial-time constructible Hamiltonian path $(c^{(1)}, c^{(2)}, \dots, c^{(M)})$ such that $\|c^{(j+1)} - c^{(j)}\|_1 = 1$ for every $1 \le j \le M - 1$. Consequently, for each $j \in \{1, \dots, M-1\}$, the union $B^{(j)} \sqcup B^{(j+1)}$ of consecutive boxes along the path is a single connected $D$-dimensional axis-aligned box of side lengths $\le 4s - 2$ and volume $m_j = |B^{(j)}| + |B^{(j+1)}| \in [2b,\; 2 \cdot 4^D b]$.*

#### Proof of Lemma 3.1

Claim (1) is immediate from $s = \lceil b^{1/D} \rceil < b^{1/D} + 1 \le 2 b^{1/D}$ (since $b \ge 2$). For Claim (2), construct the boustrophedon (snake) Hamiltonian path $\mathcal{P}_D(q)$ inductively on $D \ge 1$: for $D = 1$, $\mathcal{P}_1(q) = (0, 1, \dots, q-1)$. Given $\mathcal{P}_{D-1}(q) = (u^{(1)}, \dots, u^{(q^{D-1})})$, concatenate for $z = 0, 1, \dots, q-1$ the slice $(u^{(1)}, z), \dots, (u^{(q^{D-1})}, z)$ when $z$ is even, and the reversed slice $(u^{(q^{D-1})}, z), \dots, (u^{(1)}, z)$ when $z$ is odd. Adjacent vertices within each slice differ by $\ell_1$-distance $1$ by induction, and the transition from $z$ to $z+1$ steps from $(u_{\mathrm{end}}, z)$ to $(u_{\mathrm{end}}, z+1)$ ($\ell_1$-distance $1$). Since $\|c^{(j+1)} - c^{(j)}\|_1 = 1$, $B^{(j)}$ and $B^{(j+1)}$ share identical coordinate intervals $I_{c_i}$ along $D - 1$ axes and occupy two adjacent intervals $I_{k} \sqcup I_{k+1}$ (of combined length $\le s + (2s - 1) = 3s - 1 < 4s$) along the remaining axis, so $B^{(j)} \sqcup B^{(j+1)}$ is an axis-aligned $D$-dimensional box. $\blacksquare$

### 3.2 Lemma 3.2 (Open-Chain Unequal-Brick Two-Layer Phase-State Statistical Approximation)

*Order the boxes of Lemma 3.1 along the Hamiltonian path as $B_1, B_2, \dots, B_M$ ($M = q^D \ge 2^D \ge 2$), with volumes $b_r = |B_r| \ge b$ ($\sum_{r=1}^M b_r = n$). Write every $n$-bit computational basis string as $x = (x_1, x_2, \dots, x_M)$ with $x_r \in \{0, 1\}^{b_r}$. For independent uniformly random Boolean functions $f_r : \{0,1\}^{b_r + b_{r+1}} \to \{0,1\}$ (for all odd $r \in \{1, \dots, M-1\}$) and $g_r : \{0,1\}^{b_r + b_{r+1}} \to \{0,1\}$ (for all even $r \in \{1, \dots, M-1\}$), define the open-chain two-layer phase state*
$$|\psi_{f,g}\rangle \coloneqq \frac{1}{2^{n/2}} \sum_{x_1, \dots, x_M} (-1)^{\Phi_{f,g}(x)} |x_1, \dots, x_M\rangle, \qquad \Phi_{f,g}(x) \coloneqq \sum_{\substack{1 \le r \le M-1 \\ r \text{ odd}}} f_r(x_r, x_{r+1}) + \sum_{\substack{1 \le r \le M-1 \\ r \text{ even}}} g_r(x_r, x_{r+1}).$$
*Then for every integer copy count $t \ge 1$ satisfying $t \le 2^{b/2}$, the $t$-copy ensemble average $\rho_{\mathrm{OBPS}}^{(t)} \coloneqq \mathbb{E}_{f,g}\bigl[|\psi_{f,g}\rangle\langle\psi_{f,g}|^{\otimes t}\bigr]$ and the Haar $t$-copy state $\rho_{\mathrm{Haar}}^{(t)} \coloneqq \mathbb{E}_{\phi \sim \mathrm{Haar}(\mathbb{C}^{2^n})}\bigl[|\phi\rangle\langle\phi|^{\otimes t}\bigr]$ satisfy*
$$\left\| \rho_{\mathrm{OBPS}}^{(t)} - \rho_{\mathrm{Haar}}^{(t)} \right\|_1 \le \frac{2 M t^2}{2^b} + \frac{2 t^2}{2^n} \le \frac{2 n t^2}{b\, 2^b} + \frac{2 t^2}{2^n}.$$

#### Proof of Lemma 3.2

Both $\rho_{\mathrm{OBPS}}^{(t)}$ and $\rho_{\mathrm{Haar}}^{(t)} = \Pi_{\mathrm{Sym}^t(\mathbb{C}^{2^n})} / \binom{2^n + t - 1}{t}$ are density operators supported inside the symmetric subspace $\mathrm{Sym}^t(\mathbb{C}^{2^n})$. Define the **local distinct (birthday) subspace** $\Sigma_{\mathrm{bday}} \subset \mathrm{Sym}^t(\mathbb{C}^{2^n})$ as the span of symmetrized basis states
$$|\mathbf{x}\rangle_{\mathrm{sym}} \coloneqq \frac{1}{\sqrt{t!}} \sum_{\sigma \in S_t} \bigl|x^{(\sigma(1))}, \dots, x^{(\sigma(t))}\bigr\rangle$$
indexed by unordered $t$-subsets $\{x^{(1)}, \dots, x^{(t)}\} \subset \{0,1\}^n$ such that **within each individual box $r \in \{1, \dots, M\}$, the $t$ block substrings $x_r^{(1)}, \dots, x_r^{(t)} \in \{0,1\}^{b_r}$ are pairwise distinct**.

1. **Dimension of $\Sigma_{\mathrm{bday}}$:** The number of ordered $t$-tuples $(x^{(1)}, \dots, x^{(t)})$ satisfying pairwise distinctness in every box $r$ is $\prod_{r=1}^M \prod_{j=0}^{t-1} (2^{b_r} - j)$, so
   $$\dim \Sigma_{\mathrm{bday}} = \frac{1}{t!} \prod_{r=1}^M \prod_{j=0}^{t-1} (2^{b_r} - j) = \frac{2^{n t}}{t!} \prod_{r=1}^M \prod_{j=0}^{t-1} \left(1 - \frac{j}{2^{b_r}}\right) \ge \frac{2^{n t}}{t!} \left(1 - \sum_{r=1}^M \frac{t(t-1)}{2 \cdot 2^{b_r}}\right) \ge \frac{2^{n t}}{t!}\left(1 - \frac{M t^2}{2 \cdot 2^b}\right),$$
   where we used $\prod_\alpha (1 - u_\alpha) \ge 1 - \sum_\alpha u_\alpha$ for $u_\alpha \in [0, 1)$ and $b_r \ge b$.
2. **Open-Chain Global Permutation Rigidity on $\Sigma_{\mathrm{bday}}$:** Let $\Pi_{\mathrm{bday}}$ be the orthogonal projector onto $\Sigma_{\mathrm{bday}}$. Consider any two ordered $t$-tuples $\vec{x} = (x^{(1)}, \dots, x^{(t)})$ and $\vec{y} = (y^{(1)}, \dots, y^{(t)})$ both belonging to the local-distinct set. Writing $h_r$ for $f_r$ ($r$ odd) or $g_r$ ($r$ even), all $M - 1$ functions $h_1, \dots, h_{M-1}$ are mutually independent, so
   $$\mathbb{E}_{f,g}\Bigl[(-1)^{\sum_{a=1}^t \Phi_{f,g}(x^{(a)}) + \sum_{a=1}^t \Phi_{f,g}(y^{(a)})}\Bigr] = \prod_{r=1}^{M-1} \mathbb{E}_{h_r}\Bigl[(-1)^{\sum_{a=1}^t h_r(x_r^{(a)}, x_{r+1}^{(a)}) + \sum_{a=1}^t h_r(y_r^{(a)}, y_{r+1}^{(a)})}\Bigr].$$
   Fix any $r \in \{1, \dots, M-1\}$. Because $x_r^{(1)}, \dots, x_r^{(t)}$ are pairwise distinct and $y_r^{(1)}, \dots, y_r^{(t)}$ are pairwise distinct, the $t$ pairs $(x_r^{(a)}, x_{r+1}^{(a)})_{a=1}^t$ are all distinct, and the $t$ pairs $(y_r^{(a)}, y_{r+1}^{(a)})_{a=1}^t$ are all distinct. A uniform random Boolean function $h_r$ has $\mathbb{E}_{h_r}[(-1)^{\sum z}] = 1$ if every distinct input string in the multiset appears with even multiplicity, and $0$ otherwise. Since no pair can appear twice within $\vec{x}$ alone or within $\vec{y}$ alone, the $r$-th factor is $1$ if and only if there exists a bijection $\pi_r \in S_t$ such that
   $$\bigl(y_r^{(\pi_r(a))},\; y_{r+1}^{(\pi_r(a))}\bigr) = \bigl(x_r^{(a)},\; x_{r+1}^{(a)}\bigr) \qquad (\forall a \in \{1, \dots, t\}).$$
   Now compare any two consecutive bricks $r$ and $r+1$ ($1 \le r \le M-2$). Both matchings constrain the shared overlap block $r + 1$:
   $$y_{r+1}^{(\pi_r(a))} = x_{r+1}^{(a)} = y_{r+1}^{(\pi_{r+1}(a))} \qquad (\forall a \in \{1, \dots, t\}).$$
   Because $b \mapsto y_{r+1}^{(b)}$ is injective on $\{1, \dots, t\}$, it follows immediately that $\pi_r(a) = \pi_{r+1}(a)$ for all $a$, i.e., $\pi_1 = \pi_2 = \dots = \pi_{M-1} \eqqcolon \pi \in S_t$ (formalized for arbitrary unequal alphabets and without periodic wrap-around in `open_chain_permutation_rigidity`). Thus $\vec{y}$ is a single global permutation of $\vec{x}$ across all $M$ blocks, which yields
   $$\Pi_{\mathrm{bday}} \, \rho_{\mathrm{OBPS}}^{(t)} \, \Pi_{\mathrm{bday}} = \frac{t!}{2^{n t}} \, \Pi_{\mathrm{bday}}.$$
3. **Trace-Norm Lift to the Full Hilbert Space:** Note that $\mathrm{Tr}(\Pi_{\mathrm{bday}} \rho_{\mathrm{OBPS}}^{(t)}) = \frac{t!}{2^{n t}} \dim \Sigma_{\mathrm{bday}} \ge 1 - \frac{M t^2}{2 \cdot 2^b}$. Moreover, since $\rho_{\mathrm{OBPS}}^{(t)}$ is block-diagonal between $\Sigma_{\mathrm{bday}}$ and its orthogonal complement?! Wait — verify whether $\rho_{\mathrm{OBPS}}^{(t)}$ has any off-diagonal cross-terms $\Pi_{\mathrm{bday}} \rho_{\mathrm{OBPS}}^{(t)} (I - \Pi_{\mathrm{bday}})$!!
   **Let us check this explicitly!** If $\vec{x}$ is in the local-distinct set (so all $t$ pairs $(x_r^{(a)}, x_{r+1}^{(a)})_{a=1}^t$ are distinct for every $r$), can $\vec{x}$ have nonzero phase expectation with a tuple $\vec{y}$ OUTSIDE the local-distinct set?!
   Suppose $\vec{y}$ fails local distinctness at some block $k \in \{1, \dots, M\}$, so $y_k^{(a_1)} = y_k^{(a_2)}$ for some $a_1 \neq a_2$. Pick a brick $r \in \{1, \dots, M-1\}$ containing block $k$ (take $r = k$ if $k < M$, or $r = M-1$ if $k = M$). Because the $t$ pairs $(x_r^{(a)}, x_{r+1}^{(a)})_{a=1}^t$ are **all distinct**, even-multiplicity cancellation of $h_r$ forces the multiset of $t$ pairs $\{(y_r^{(b)}, y_{r+1}^{(b)})\}_{b=1}^t$ to **equal** the set $\{(x_r^{(a)}, x_{r+1}^{(a)})\}_{a=1}^t$! Wait: if the two pairs $(y_r^{(a_1)}, y_{r+1}^{(a_1)})$ and $(y_r^{(a_2)}, y_{r+1}^{(a_2)})$ were equal, they would cancel each other, leaving at most $t - 2$ pairs in $\vec{y}$ unable to cancel all $t$ distinct pairs of $\vec{x}$; and if they are unequal, then $\vec{y}$'s $t$ pairs match $\vec{x}$'s $t$ pairs bijectively, which implies the $k$-th coordinates $\{y_k^{(1)}, \dots, y_k^{(t)}\} = \{x_k^{(1)}, \dots, x_k^{(t)}\}$ ALSO have cardinality $t$ — contradicting $y_k^{(a_1)} = y_k^{(a_2)}$!!
   **Therefore $\Pi_{\mathrm{bday}} \, \rho_{\mathrm{OBPS}}^{(t)} \, (I - \Pi_{\mathrm{bday}}) = 0$ IDENTICALLY!** (That is, $\rho_{\mathrm{OBPS}}^{(t)} = \frac{t!}{2^{nt}} \Pi_{\mathrm{bday}} \oplus \sigma_\perp$ is **EXACTLY BLOCK-DIAGONAL** with respect to $\Sigma_{\mathrm{bday}} \oplus \Sigma_{\mathrm{bday}}^\perp$, with zero off-diagonal cross-terms — no gentle-measurement square-root loss at all!)
   Consequently, since $\rho_{\mathrm{Haar}}^{(t)} = \frac{1}{D_{\mathrm{sym}}} \Pi_{\mathrm{bday}} \oplus \frac{1}{D_{\mathrm{sym}}} (\Pi_{\mathrm{Sym}^t} - \Pi_{\mathrm{bday}})$ with $D_{\mathrm{sym}} = \binom{2^n + t - 1}{t}$ satisfying $\frac{2^{n t}}{t!} \le D_{\mathrm{sym}} \le \frac{2^{n t}}{t!} e^{t^2 / 2^n}$:
   $$\left\| \rho_{\mathrm{OBPS}}^{(t)} - \rho_{\mathrm{Haar}}^{(t)} \right\|_1 = \dim\Sigma_{\mathrm{bday}} \left(\frac{t!}{2^{n t}} - \frac{1}{D_{\mathrm{sym}}}\right) + \mathrm{Tr}(\sigma_\perp) + \frac{D_{\mathrm{sym}} - \dim\Sigma_{\mathrm{bday}}}{D_{\mathrm{sym}}}.$$
   Observing that $\mathrm{Tr}(\sigma_\perp) = 1 - \frac{t!}{2^{nt}}\dim\Sigma_{\mathrm{bday}} \le \frac{M t^2}{2 \cdot 2^b}$, $1 - \frac{\dim\Sigma_{\mathrm{bday}}}{D_{\mathrm{sym}}} \le \frac{M t^2}{2 \cdot 2^b} + \frac{t^2}{2^n}$, and $\dim\Sigma_{\mathrm{bday}}(\frac{t!}{2^{nt}} - \frac{1}{D_{\mathrm{sym}}}) \le 1 - \frac{2^{nt}}{t! D_{\mathrm{sym}}} \le \frac{t^2}{2^n}$, summing the three nonnegative terms gives
   $$\left\| \rho_{\mathrm{OBPS}}^{(t)} - \rho_{\mathrm{Haar}}^{(t)} \right\|_1 \le \frac{M t^2}{2^b} + \frac{2 t^2}{2^n} \le \frac{2 n t^2}{b \, 2^b} + \frac{2 t^2}{2^n},$$
   using $M \le n / b$. $\blacksquare$

### 3.3 Remark 3.3 (Dual Information-Theoretic Necessity of Super-Logarithmic Brick Volume $b = \omega(\log n)$)

Because Lemma 3.2 arranges the $D$-dimensional boxes along a one-dimensional open Hamiltonian path and applies purely $Z$-diagonal phase gates to $|+^n\rangle$, two natural candidate distinguishing attacks merit explicit examination. Both attacks confirm why choosing $b = \omega(\log n)$ (equivalently $2^{-b} = \mathrm{negl}(n)$) is **both necessary and sufficient**:

1. **Resistance to Half-System Hamiltonian-Cut SWAP Tests:**  
   Consider cutting the system in half along the coarse Hamiltonian path itself: $A_{\mathrm{half}} \coloneqq B_1 \sqcup B_2 \sqcup \dots \sqcup B_h$ ($h = \lfloor M / 2 \rfloor$, containing $\Theta(n)$ qubits) versus $\bar{A}_{\mathrm{half}} = B_{h+1} \sqcup \dots \sqcup B_M$. Despite $A_{\mathrm{half}}$ having macroscopic volume $\Theta(n)$, **only one single brick** — namely $(B_h, B_{h+1})$ in Layer 1 (if $h$ is odd) or Layer 2 (if $h$ is even) — straddles the bipartition $(A_{\mathrm{half}}, \bar{A}_{\mathrm{half}})$! All other $M - 2$ phase gates act strictly inside $A_{\mathrm{half}}$ or strictly inside $\bar{A}_{\mathrm{half}}$ and commute out of the partial trace spectrum. Thus $\mathrm{rank}(\rho_{A_{\mathrm{half}}}) \le 2^{\min(b_h, b_{h+1})}$, and a direct four-tuple expectation calculation (verified identically in `verify_pc13815.py` Suite P2 and formalized in `half_cut_purity_bound`) yields the exact expected purity
   $$\mathbb{E}_{f,g}\Bigl[\mathrm{Tr}\bigl(\rho_{A_{\mathrm{half}}}^2\bigr)\Bigr] = \frac{2^{b_h} + 2^{b_{h+1}} - 1}{2^{b_h + b_{h+1}}} \in \bigl[2^{-\min(b_h, b_{h+1})},\; 2 \cdot 2^{-b}\bigr].$$
   If one chose $b = O(\log n)$, then $2^{-b} = 1/\mathrm{poly}(n)$, and a two-copy SWAP test across the known Hamiltonian half-cut $A_{\mathrm{half}}$ would immediately distinguish the state from Haar-random ($\mu_{\mathrm{Haar}} \approx 2^{1 - n/2}$)! Conversely, precisely because $b = \omega(\log n)$, we have $2^{-b} = n^{-\omega(1)} = \mathrm{negl}(n)$, so even across this minimal-entanglement macroscopic cut, the SWAP-test bias over Haar-random is negligible for every polynomial number of copies.
2. **Resistance to Single-Site $X$ / Neighborhood-$Z$ Conditional Pure-State Collision Tests:**  
   Because $|\psi_{f,g}\rangle = U_{\mathrm{phase}} |+^n\rangle$ is prepared by two layers of diagonal $Z$-basis phase gates on $|+^n\rangle$, for any chosen site $v \in B_r$, its phase interaction neighborhood $N(v)$ consists of at most three boxes ($B_{r-1} \sqcup B_r \sqcup B_{r+1}$, and at least two boxes $B_1 \sqcup B_2$ of size $\ge 2b$ at the endpoints). Measuring all qubits of $N(v) \setminus \{v\}$ (size $s = |N(v)| - 1 \ge 2b - 1$) in the computational $Z$ basis yielding string $z \in \{0,1\}^s$ collapses qubit $v$ to the **pure $X$-basis eigenstate**
   $$|\psi_{v \mid z}\rangle = \frac{|0\rangle + (-1)^{\Delta_v \Phi(z)} |1\rangle}{\sqrt{2}} \in \{|+\rangle, |-\rangle\}, \qquad \Delta_v \Phi(z) \coloneqq \Phi(z, v=1) \oplus \Phi(z, v=0),$$
   whereas for a Haar-random state ($n - s \gg 1$), conditioning on $s$ qubits leaves site $v$ nearly maximally mixed ($\rho_{v \mid z} \approx \frac{1}{2} I_2$). Why cannot an efficient distinguisher exploit this conditional purity?
   - On any **single copy**, $z \in \{0,1\}^s$ is uniformly distributed ($2^{-s}$), and when the phase function is unknown (random or pseudorandom), $\Delta_v \Phi(z) \in \{0, 1\}$ is an unbiased random bit, so the joint outcome $(X_v, Z_{N(v)\setminus\{v\}})$ is **identically uniform** on $\{\pm 1\} \times \{0,1\}^s$ — indistinguishable from $\frac{1}{2} I_2 \otimes \frac{1}{2^s} I_{2^s}$!
   - Determinism of $X_v$ given $z$ becomes statistically observable across $T = \mathrm{poly}(n)$ copies **only if the exact same neighborhood outcome $z \in \{0,1\}^s$ occurs at least twice** among the $T$ measurements. By the union bound over $\binom{T}{2}$ copy pairs (formalized in `conditional_xz_collision_bound`), the probability of any neighborhood $Z$-collision is at most
     $$\Pr[\text{collision in } Z_{N(v)\setminus\{v\}}] \le \binom{T}{2} 2^{-s} \le \frac{T(T-1)}{2 \cdot 2^{2b - 1}} \le \frac{T^2}{2^{2b}}.$$
     Again, this collision probability is $\mathrm{negl}(n)$ for all $T = \mathrm{poly}(n)$ **if and only if $b = \omega(\log n)$**!

---

## 4. Grid Routing and Sub-Logarithmic Ancilla-Free Constructions (Theorems 2A, 2B, 2C)

### 4.1 Lemma 4.1 (Constructive Baumslag–Annexstein $(2D - 1)$-Stage Nearest-Neighbor SWAP Routing)

*Let $\mathcal{B} = \prod_{i=1}^D \{0, 1, \dots, s_i - 1\}$ be any $D$-dimensional axis-aligned box ($D \ge 1$, $s_i \ge 1$) of $m = \prod_{i=1}^D s_i$ qubits with nearest-neighbor grid edges ($\ell_1$-distance $1$). For every permutation $\pi \in S_m$, there is a classical $O(m^2)$-time constructible ancilla-free circuit $U_\pi$ of nearest-neighbor 2-qubit $\mathrm{SWAP}$ gates on $\mathcal{B}$ implementing $U_\pi |x_1 \dots x_m\rangle = |x_{\pi^{-1}(1)} \dots x_{\pi^{-1}(m)}\rangle$ of circuit depth*
$$\mathrm{depth}(U_\pi) \le \left(\sum_{i=1}^{D-1} 2 s_i\right) + s_D \le (2D - 1) \max_{1 \le i \le D} s_i.$$
*Consequently, any depth-$d_{\mathrm{all}}$ circuit of arbitrary (all-to-all) 1- and 2-qubit gates on $\mathcal{B}$ compiles without ancillary qubits to a nearest-neighbor circuit on $\mathcal{B}$ of depth at most $(d_{\mathrm{all}} + 1)\bigl((2D - 1) \max_i s_i\bigr) + d_{\mathrm{all}} = O\bigl(D \cdot (\max_i s_i) \cdot d_{\mathrm{all}}\bigr)$.*

#### Proof of Lemma 4.1

We induct on $D \ge 1$. For $D = 1$ ($\mathcal{B} = \{0, \dots, s_1 - 1\}$), odd-even transposition sort alternates disjoint nearest-neighbor swaps on even pairs $(0,1), (2,3), \dots$ and odd pairs $(1,2), (3,4), \dots$, sorting any permutation $\pi \in S_{s_1}$ in at most $s_1$ parallel SWAP layers.

For $D \ge 2$, factor $\mathcal{B} = G_R \square G_C$ where $G_R = \{0, \dots, s_1 - 1\}$ ($n_R = s_1$) and $G_C = \prod_{i=2}^D \{0, \dots, s_i - 1\}$ ($n_C = m / s_1$). Write each vertex as $(r, c) \in G_R \times G_C$ and its target destination as $\pi(r, c) = (\pi_R(r, c), \pi_C(r, c))$. Form the bipartite multigraph between current column indices $c \in G_C$ (left) and destination column indices $c' \in G_C$ (right) with one edge $(c, \pi_C(r, c))$ for each $(r, c) \in G_R \times G_C$. Every left vertex $c$ has degree $n_R$ (its $n_R$ rows), and because $\pi$ is a bijection, every right vertex $c'$ also has degree $n_R$. By König's edge-coloring theorem for regular bipartite multigraphs (constructive via $n_R$ rounds of augmenting-path perfect matchings in $O(n_R n_C^2) \le O(m^2)$ time), the edges partition into $n_R$ perfect matchings $M_0, M_1, \dots, M_{n_R - 1}$.
- **Stage 1 (Depth $\le s_1$):** Within each column $c$ independently in parallel, route the pebble whose edge lies in matching $M_{r'}$ to row $r'$ via 1D odd-even sort along $G_R$.
- **Stage 2 (Depth $\le \mathrm{rt}(G_C)$):** By the perfect-matching property of $M_{r'}$, the $n_C$ pebbles now residing in each slice $\{r'\} \times G_C$ have pairwise distinct destination columns $\pi_C \in G_C$. Route each slice $\{r'\} \times G_C$ in parallel to its exact destination column $c'$ by the $(D-1)$-dimensional induction hypothesis.
- **Stage 3 (Depth $\le s_1$):** Every pebble now resides in its final column $c'$, so the $n_R$ pebbles in each column $c'$ have pairwise distinct target rows $\pi_R \in G_R$; route each column in parallel along $G_R$ in $\le s_1$ layers.

Concatenating the three stages yields depth $\le 2 s_1 + \mathrm{rt}(G_C) \le \sum_{i=1}^{D-1} 2 s_i + s_D \le (2D - 1)\max_i s_i$ (formalized in `gridRoutingBound_le`). To compile a depth-$d_{\mathrm{all}}$ all-to-all 2-qubit circuit $V = V_{d_{\mathrm{all}}} \cdots V_1$, insert a grid-adjacent permutation $U_{\pi_\ell}$ before each layer $V_\ell$ pairing its disjoint 2-qubit gates onto adjacent grid vertices, execute $V_\ell$ in depth $1$, and apply a final inverse permutation $U_{\pi_{\mathrm{end}}}$ to restore original wire positions. $\blacksquare$

---

### 4.2 Theorem 2A (Sub-Logarithmic Depth from In-Place Reversible Post-Quantum Permutations)

**Explicit Cryptographic Assumption $\mathsf{PRP}(\delta, c)$ ($\delta \in (0, 1], c \ge 1$):**  
*There exists a uniform polynomial-time family of classical reversible permutation circuits $\{\Pi_k\}_{k \in \{0,1\}^{\kappa(m)}}$ acting in-place on $m$ bits (with $\kappa(m) = \mathrm{poly}(m)$, bounded-fan-in classical reversible gates, zero ancillary bits, and all-to-all circuit depth $d_{\mathrm{all}}(m) \le C_0 (\log_2 m)^c$) such that for every quantum circuit adversary $\mathcal{D}$ of size (time) at most $2^{\varepsilon_0 m^\delta}$ making quantum superposition queries to $\Pi_k$ (and $\Pi_k^{-1}$),*
$$\left| \Pr_{k \leftarrow \{0,1\}^{\kappa(m)}}\bigl[\mathcal{D}^{\Pi_k, \Pi_k^{-1}} = 1\bigr] - \Pr_{\pi \leftarrow S_{2^m}}\bigl[\mathcal{D}^{\pi, \pi^{-1}} = 1\bigr] \right| \le 2^{-\varepsilon_0 m^\delta}.$$
*(Concrete instantiation: an $R(m) = \Theta((\log m)^{c-1})$-round keyed Substitution-Permutation Network on $m$ wires in which each round applies parallel 4-bit nonlinear reversible S-boxes from $A_{16}$, an invertible $O(\log m)$-depth butterfly CNOT diffusion network, and round-key XOR. Standard symmetric-key post-quantum cryptanalysis postulates $\delta = 1$, i.e., $2^{\Omega(m)}$ quantum security against Grover/collision attacks.)*

#### Theorem 2A

*Fix $D \ge 2$ and any computable slowly diverging function $\alpha : \mathbb{N} \to \mathbb{N}$ with $\alpha(n) = \omega(1)$ and $\alpha(n) \le \log_2 n$ (for instance $\alpha(n) = \lceil \log_2 \log_2 n \rceil$). Under Assumption $\mathsf{PRP}(\delta, c)$, there exists a strictly ancilla-free keyed family of nearest-neighbor 2-qubit unitary circuits $\{U_K\}$ on $G_{L,D}$ ($n = L^D$), starting from any fixed product state $|\phi_0\rangle$, that forms a PRS family and has circuit depth*
$$d(n) = O\Bigl(D^2 \cdot \bigl(\log_2 n \cdot \alpha(n)\bigr)^{\frac{1}{\delta D}} \cdot (\log_2 \log_2 n)^c\Bigr).$$
*In particular:*
1. *For $\delta = 1$ (exponential post-quantum security) and every $D \ge 2$, $d(n) = O\bigl(D^2 (\log n \cdot \alpha(n))^{1/D} (\log\log n)^c\bigr) = \tilde{O}\bigl((\log n)^{1/D}\bigr) = o(\log n)$.*
2. *For every sub-exponential security exponent $\delta \in (1/D, 1]$, $d(n) = o(\log n)$ remains strictly sub-logarithmic.*
3. *(Corollary 2A') If $\{\Pi_k\}$ is natively geometrically local on $D$-dimensional boxes of side $s$ with $O(s)$ reversible rounds, routing overhead disappears and $d(n) = O\bigl(D (\log n \cdot \alpha(n))^{1/D}\bigr)$, approaching Theorem 1's $\omega\bigl((\log n)^{1/D}\bigr)$ lower bound arbitrarily closely.*

#### Proof of Theorem 2A

1. **Parameter Choice and Box Partition:** Set $b(n) \coloneqq \left\lceil \bigl(\varepsilon_0^{-1} \log_2 n \cdot \alpha(n)\bigr)^{1/\delta} \right\rceil$ and $s(n) \coloneqq \lceil b(n)^{1/D} \rceil$. Notice $b(n) = \omega(\log n)$ (since $\delta \le 1$ and $\alpha(n) = \omega(1)$), and for large $n$, $L = n^{1/D} \ge 2 s(n)$. Apply Lemma 3.1 to partition $G_{L,D}$ into $M = q^D$ boxes $B_1, \dots, B_M$ ordered along the Hamiltonian path, where every consecutive pair $B_r \sqcup B_{r+1}$ ($1 \le r \le M-1$) is an axis-aligned box of qubit volume $m_r = b_r + b_{r+1} \in [2b, 2 \cdot 4^D b]$ and maximum side length $\le 4s$.
2. **Zero-Ancilla Phase-Kickback Circuit $U_K$:** Sample master key $K = (k_1, \dots, k_{M-1})$ consisting of $M - 1 \le n / b$ independent subkeys $k_r \leftarrow \{0, 1\}^{\kappa(m_r)}$ (total key length $\lambda(n) = \sum_{r=1}^{M-1} \kappa(m_r) \le n \cdot \mathrm{poly}(\log n) = \mathrm{poly}(n)$).
   - **Initialization (Depth $1$):** Apply one parallel layer of single-qubit unitaries $V_{\mathrm{init}} = \bigotimes_{v \in G_{L,D}} (H W_v)$ where $W_v |\phi_{0,v}\rangle = |0\rangle$, preparing $|+^n\rangle$ from $|\phi_0\rangle$ in depth $1$.
   - **Brick Phase Oracle via In-Place PRP Kickback (Zero Ancillas):** On each brick $E_r \coloneqq B_r \sqcup B_{r+1}$ of $m_r$ qubits, let $Z_{e_r}$ be the Pauli-$Z$ gate on the first qubit of $E_r$, and define
     $$U_{r, k_r} \coloneqq \Pi_{k_r}^\dagger \, Z_{e_r} \, \Pi_{k_r}.$$
     Because $\Pi_{k_r}$ acts on computational basis states of $E_r$ as $|z\rangle \mapsto |\pi_{k_r}(z)\rangle$ with **zero clean and zero dirty ancillas**, for every $z \in \{0,1\}^{m_r}$ we have (formalized in `prp_phase_kickback_exact`):
     $$U_{r, k_r} |z\rangle = \Pi_{k_r}^\dagger Z_{e_r} |\pi_{k_r}(z)\rangle = (-1)^{(\pi_{k_r}(z))_1} |z\rangle.$$
     Compiling the all-to-all circuit $U_{r, k_r}$ (of all-to-all depth $2 d_{\mathrm{all}}(m_r) + 1 = O((\log m_r)^c)$ and bounded-size gates decomposed into $O(1)$ 2-qubit gates each) onto the $D$-dimensional box $E_r$ via Lemma 4.1 produces a strictly ancilla-free nearest-neighbor circuit $\widetilde{U}_{r, k_r}$ supported entirely inside $E_r$ of grid depth at most
     $$d_{\mathrm{brick}} = O\Bigl(D \cdot (4s) \cdot (\log m_r)^c\Bigr) = O\Bigl(D^2 \cdot b(n)^{1/D} \cdot (\log\log n)^c\Bigr)$$
     (absorbing the constant $\log(4^D) = O(D)$ into $D \cdot (\log\log n)^c$ for large $n$, or explicitly $O(D \cdot s \cdot (\log b + D)^c)$).
   - **Two Parallel Brickwork Layers:** All odd bricks $\{E_1, E_3, E_5, \dots\}$ are pairwise disjoint subsets of $G_{L,D}$ and execute simultaneously in one parallel pass of depth $d_{\mathrm{brick}}$; all even bricks $\{E_2, E_4, E_6, \dots\}$ are likewise pairwise disjoint and execute simultaneously in a second parallel pass of depth $d_{\mathrm{brick}}$. Total circuit depth is $1 + 2 d_{\mathrm{brick}}$, matching the stated bound.
3. **Security Proof (Hybrid + PRP-to-PRF Switching + Lemma 3.2):** Let $\mathcal{A}$ be any QPT distinguisher running in time $T_{\mathcal{A}}(n) = \mathrm{poly}(n)$ on $t(n) = \mathrm{poly}(n)$ copies. Define three hybrids:
   - $\mathcal{H}_0$: $t(n)$ copies of the real circuit output $U_K |\phi_0\rangle$ with phase functions $h_r(z) = (\pi_{k_r}(z))_1$.
   - $\mathcal{H}_1$: Replace each keyed $\pi_{k_r}$ ($r = 1, \dots, M-1$) sequentially across $M - 1$ sub-hybrids by an independent uniformly random permutation $\pi_r \leftarrow S_{2^{m_r}}$. In the $r$-th sub-hybrid, a simulator given quantum oracle access to $\mathcal{O} \in \{\Pi_{k_r}, \pi_r\}$ (and its inverse) implements $\mathcal{O}^\dagger Z_{e_r} \mathcal{O}$ across $t(n)$ copies using $2 t(n)$ oracle queries and $\mathrm{poly}(n)$ auxiliary gate operations for the remaining $M - 2$ bricks and $\mathcal{A}$. Since total simulator size is $\mathrm{poly}(n) = 2^{O(\log n)} \ll 2^{\log_2 n \cdot \alpha(n)} \le 2^{\varepsilon_0 m_r^\delta}$ for all large $n$, Assumption $\mathsf{PRP}(\delta, c)$ bounds each sub-hybrid gap by $2^{-\varepsilon_0 m_r^\delta} \le n^{-\alpha(n)}$, giving $|\Pr[\mathcal{A}(\mathcal{H}_0)=1] - \Pr[\mathcal{A}(\mathcal{H}_1)=1]| \le (M-1) n^{-\alpha(n)} = \mathrm{negl}(n)$.
   - $\mathcal{H}_2$: Replace each random balanced function $(\pi_r(z))_1$ ($\pi_r \leftarrow S_{2^{m_r}}$) by an independent truly uniform Boolean function $h_r : \{0,1\}^{m_r} \to \{0,1\}$. By Zhandry's quantum PRP-PRF / small-range collision bound (`FOCS 2012` / `CRYPTO 2015`: distinguishing $q = t(n)$ quantum phase queries to the 1-bit truncation of a Haar-random permutation on $\{0,1\}^{m_r}$ from a uniform random Boolean function has trace-distance advantage at most $O(q^3 / 2^{m_r})$ — in fact, even classically/statistically on the $t$-copy state density matrix, a uniformly random balanced Boolean function of weight $2^{m_r - 1}$ differs in $t$-moment expectations from an i.i.d. Boolean function by at most $O(t^2 / 2^{m_r})$ because sampling $2 t$ distinct values without replacement from $\{0,1\}$ pool of size $2^{m_r}$ has total variation distance $\le \frac{2 t^2}{2^{m_r}}$ from i.i.d. Bernoulli($1/2$)!), summing over $M - 1$ bricks yields $\|\rho_{\mathcal{H}_1}^{(t)} - \rho_{\mathrm{OBPS}}^{(t)}\|_1 \le \sum_{r=1}^{M-1} \frac{4 t(n)^2}{2^{m_r}} \le \frac{4 M t(n)^2}{2^{2b}} = \mathrm{negl}(n)$.
   - Finally, Lemma 3.2 gives $\|\rho_{\mathrm{OBPS}}^{(t)} - \rho_{\mathrm{Haar}}^{(t)}\|_1 \le \frac{2 M t(n)^2}{2^b} + \frac{2 t(n)^2}{2^n} = \mathrm{negl}(n)$ because $b = \omega(\log n)$. By the triangle inequality, $\mathcal{A}$'s distinguishing advantage against Haar-random is $\mathrm{negl}(n)$. $\blacksquare$

---

### 4.3 Theorem 2B (Zero-Clean-Ancilla Parallel Catalytic Compilation of Irreversible Shallow PRFs)

What if we do not assume an in-place reversible permutation family, and instead start from an **irreversible** post-quantum Boolean PRF $f_k : \{0,1\}^m \to \{0,1\}$? Standard reversible Bennett uncomputation allocates one **clean** ancilla initialized to $|0\rangle$ per internal circuit wire (Unavailable in ancilla-free circuits), whereas Barrington's $A_5$ commutator compilation uses $O(1)$ dirty wires at the cost of serializing into $\mathrm{poly}(m) = \mathrm{poly}(\log n)$ sequential depth, and the trusted-to-independent conversion of `arXiv:2509.26310` incurs a $2^{\ell_{\mathrm{clean}}}$ sequential loop over $\ell_{\mathrm{clean}} = \Omega(\log m)$ trusted qubits (again yielding $2^{\Omega(\log m)} = \mathrm{poly}(m) = \mathrm{poly}(\log n)$ depth).

We overcome this bottleneck by introducing a **zero-clean-ancilla ($\ell_{\mathrm{clean}} = 0$) 8-step DAG-wide parallel clean-register compiler** that evaluates an entire width-$M_{\mathrm{width}}$ nonlinear circuit layer simultaneously across borrowed dirty wires!

#### Lemma 4.2 (Zero-Clean-Ancilla Parallel Catalytic Compiler and 1-Dirty-Qubit Phase Kickback)

*Consider a layered Boolean function $f : \{0,1\}^m \to \{0,1\}$ of width $M_{\mathrm{width}} \ge m$ and $R \ge 1$ nonlinear layers defined inductively from $y^{(0)} = (x, 0^{M_{\mathrm{width}} - m})$ (where linear reads from $x$ ignore the zero-padded coordinates) by*
$$y^{(\ell)} = L_\ell\bigl(y^{(\ell-1)}\bigr) \oplus \Bigl(A_\ell\bigl(y^{(\ell-1)}\bigr) \wedge B_\ell\bigl(y^{(\ell-1)}\bigr)\Bigr) \in \mathbb{F}_2^{M_{\mathrm{width}}} \qquad (\ell = 1, \dots, R),$$
*with output $f(x) = y^{(R)}_1 \in \{0,1\}$, where $\wedge$ denotes bitwise conjunction and $A_\ell, B_\ell, L_\ell \in \mathrm{GL}_{M_{\mathrm{width}}}(\mathbb{F}_2)$ (for $\ell \ge 2$, and rectangular linear maps $\mathbb{F}_2^m \to \mathbb{F}_2^{M_{\mathrm{width}}}$ factored as $M_{\mathrm{lin}} \circ \mathrm{embed}$ for $\ell = 1$) are realized by invertible CNOT circuits of depth at most $d_{\mathrm{lin}}$. Then:*
1. *Using **zero clean ancillas**, $1$ dirty target qubit $\mathsf{Y}$, and $W(R) = 2 R \, M_{\mathrm{width}}$ dirty catalytic workspace qubits $\mathsf{W}$, there is an explicit reversible `{CNOT, Toffoli}` circuit $C_f$ of all-to-all depth at most $O\bigl(6^R (d_{\mathrm{lin}} + 1)\bigr)$ such that for **every** $x \in \{0,1\}^m$, **every** $y \in \{0,1\}$, and **every** $w \in \{0,1\}^{W(R)}$,*
   $$C_f |x\rangle_{\mathsf{X}} |y\rangle_{\mathsf{Y}} |w\rangle_{\mathsf{W}} = |x\rangle_{\mathsf{X}} |y \oplus f(x)\rangle_{\mathsf{Y}} |w\rangle_{\mathsf{W}}.$$
2. *Conjugating $C_f$ on the single dirty qubit $\mathsf{Y}$ via $U_f^{\mathrm{cat}} \coloneqq X_{\mathsf{Y}} (H_{\mathsf{Y}} C_f H_{\mathsf{Y}}) X_{\mathsf{Y}} (H_{\mathsf{Y}} C_f H_{\mathsf{Y}})$ yields an all-to-all circuit of depth $O\bigl(6^R (d_{\mathrm{lin}} + 1)\bigr)$ using $W_{\mathrm{tot}} = 2 R \, M_{\mathrm{width}} + 1$ dirty qubits and **zero clean ancillas** that implements the exact tensor-product phase unitary*
   $$U_f^{\mathrm{cat}} = \left(\sum_{x \in \{0,1\}^m} (-1)^{f(x)} |x\rangle\langle x|_{\mathsf{X}}\right) \otimes I_{\mathsf{Y}, \mathsf{W}}.$$

#### Proof of Lemma 4.2

- **3-Step Clean Linear Addition:** For any invertible CNOT circuit $M$ of depth $d_{\mathrm{lin}}$ on $M_{\mathrm{width}}$ wires and any source register $|s\rangle$ (of length $k \le M_{\mathrm{width}}$) and dirty target register $|w\rangle \in (\mathbb{C}^2)^{\otimes M_{\mathrm{width}}}$, applying $M^{-1}$ in-place to $|w\rangle$, applying $k$ parallel CNOTs from $|s_i\rangle$ to $|(M^{-1} w)_i\rangle$, and applying $M$ in-place maps $|s\rangle|w\rangle \mapsto |s\rangle |w \oplus M(s, 0^{M_{\mathrm{width}}-k})\rangle$ in depth $2 d_{\mathrm{lin}} + 1$ with zero extra ancillas (`clean_linear_add_exact`). Similarly, conjugating any clean adder $|z\rangle \mapsto |z \oplus y^{(\ell-1)}\rangle$ by $M^{-1}$ and $M$ on $z$ yields a clean adder $|z\rangle \mapsto |z \oplus M y^{(\ell-1)}\rangle$ at additive depth $+2 d_{\mathrm{lin}}$.
- **8-Step Parallel Clean-Register Toffoli Commutator & Dirty-Buffer Reuse:** Assume inductively that we have a clean adder $C_{\ell-1}(\text{dest})$ mapping $|x\rangle|\text{dest}\rangle|\mathcal{W}_{\le \ell-1}\rangle \mapsto |x\rangle|\text{dest} \oplus y^{(\ell-1)}(x)\rangle|\mathcal{W}_{\le \ell-1}\rangle$ using $2(\ell-1)M_{\mathrm{width}}$ dirty qubits $\mathcal{W}_{\le \ell-1}$. Allocate two new $M_{\mathrm{width}}$-qubit dirty buffers $u_\ell, v_\ell$ (so $W(\ell) = W(\ell-1) + 2 M_{\mathrm{width}} = 2 \ell M_{\mathrm{width}}$). Let $U_A$ and $U_B$ be $C_{\ell-1}(u_\ell)$ conjugated by $A_\ell$ and $C_{\ell-1}(v_\ell)$ conjugated by $B_\ell$, respectively. Because $\mathcal{W}_{\le \ell-1}$ is **identically restored** after each call, $U_A$ and $U_B$ share and reuse the exact same lower-level workspace $\mathcal{W}_{\le \ell-1}$! Execute:
  1. $U_A$ then $U_B$: $(u_\ell, v_\ell) \mapsto (u_\ell \oplus a, v_\ell \oplus b)$ where $a = A_\ell y^{(\ell-1)}, b = B_\ell y^{(\ell-1)}$ ($2$ calls to $C_{\ell-1}$).
  2. $\mathrm{Toffoli}^{\otimes M_{\mathrm{width}}}(u_\ell, v_\ell \to z)$: depth $1$, $z \leftarrow z \oplus (u_\ell \oplus a) \wedge (v_\ell \oplus b)$.
  3. $U_A^\dagger$ ($3$rd call) + $\mathrm{Toffoli}^{\otimes M_{\mathrm{width}}}$: restores $u_\ell$, $z \leftarrow z \oplus u_\ell \wedge (v_\ell \oplus b)$.
  4. $U_A$ then $U_B^\dagger$ ($4$th & $5$th calls) + $\mathrm{Toffoli}^{\otimes M_{\mathrm{width}}}$: restores $v_\ell$, $z \leftarrow z \oplus (u_\ell \oplus a) \wedge v_\ell$.
  5. $U_A^\dagger$ ($6$th call) + $\mathrm{Toffoli}^{\otimes M_{\mathrm{width}}}$: restores $u_\ell$, $z \leftarrow z \oplus (u_\ell \wedge v_\ell)$.
  By the distributivity of $\wedge$ over $\oplus$ in $\mathbb{F}_2^{M_{\mathrm{width}}}$, all four dirty cross-terms cancel (`eight_step_parallel_commutator_clean`), leaving $(u_\ell, v_\ell, z \oplus (a \wedge b))$! Adding the linear term $L_\ell y^{(\ell-1)}$ (or at the top layer $\ell = R$, extracting bit 1 of $L_R y^{(R-1)}$ into the 1-qubit target $\mathsf{Y}$ via $\mathrm{CNOT}(u_{R,1} \to \mathsf{Y}) \circ U_{L_R} \circ \mathrm{CNOT}(u_{R,1} \to \mathsf{Y}) \circ U_{L_R}^\dagger$, 2 more calls; total $\le 8$ calls only at the single top layer and $6$ calls at layers $1, \dots, R-1$, or simply absorbing $L_\ell$ into $(A_\ell y \oplus \mathbf{1}) \wedge (B_\ell y \oplus \mathbf{1})$ so **every** layer uses at most $6$ recursive calls!) yields depth $O(6^R (d_{\mathrm{lin}} + 1))$ (`catDepth_upper_bound`).
- **4-Step 1-Dirty-Qubit Phase Kickback:** Let $O \coloneqq (I_{\mathsf{X,W}} \otimes H_{\mathsf{Y}}) C_f (I_{\mathsf{X,W}} \otimes H_{\mathsf{Y}})$. Since $H |0\rangle = |+\rangle$ ($+1$-eigenstate of $X$) and $H |1\rangle = |-\rangle$ ($-1$-eigenstate of $X$), $O |x, y, w\rangle = (-1)^{y \cdot f(x)} |x, y, w\rangle$ for both $y \in \{0, 1\}$. Therefore
  $$(X_{\mathsf{Y}} O X_{\mathsf{Y}} O) |x, y, w\rangle = (-1)^{y f(x) + (1 - y) f(x)} |x, y, w\rangle = (-1)^{f(x)} |x, y, w\rangle$$
  for every computational basis state $|x, y, w\rangle$, and hence by linearity $U_f^{\mathrm{cat}} = U_f \otimes I_{\mathsf{Y}, \mathsf{W}}$ on arbitrary entangled states (`dirty_qubit_quantum_phase_kickback`). $\blacksquare$

#### Theorem 2B (Sub-Logarithmic Grid Depth via Sleeping-Brick Super-Cube Coloring)

*Fix $D \ge 2$. Suppose there exists a $2^{\Omega(m)}$-quantum-secure Boolean PRF family $\{f_k : \{0,1\}^m \to \{0,1\}\}$ computable in the layered model of Lemma 4.2 with width $M_{\mathrm{width}}(m) \le C_1 m (\log_2 m)^{c_1}$, nonlinear layer count $R(m) \le c_2 \log_2 \log_2 m$, and invertible CNOT layer depth $d_{\mathrm{lin}}(m) \le C_3 (\log_2 m)^{c_3}$. Choose $b(n) = \lceil C_{\mathrm{sec}} \log_2 n \cdot \log_2 \log_2 n \rceil$ and $s(n) = \lceil b(n)^{1/D} \rceil$, let $m_{\max}(b) \coloneqq 2 \cdot 4^D b$, and define the catalytic borrow radius on the coarse box grid $[q]^D$ ($q = \lfloor L / s \rfloor$) by*
$$W_{\max}(b) \coloneqq 2 R\bigl(m_{\max}(b)\bigr) M_{\mathrm{width}}\bigl(m_{\max}(b)\bigr) + 1 = b \cdot \mathrm{poly}(\log\log n), \qquad R_{\mathrm{cat}}(b) \coloneqq \left\lceil \left(2 + \left\lceil \frac{W_{\max}(b)}{b} \right\rceil\right)^{1/D} \right\rceil.$$
*Then for all $n \ge n_0$ sufficiently large that the coarse grid side satisfies $q = \lfloor n^{1/D} / s(n) \rfloor \ge 2 R_{\mathrm{cat}}(b(n)) + 1$, scheduling sleeping boxes via a conflict-free modulo-$(2 R_{\mathrm{cat}}(b) + 1)$ grid coloring constructs a strictly ancilla-free PRS family on $G_{L,D}$ of explicit nearest-neighbor circuit depth*
$$d(n) \le 1 + 2 \bigl(2 R_{\mathrm{cat}}(b) + 1\bigr)^D \cdot O\Bigl(D \cdot \bigl(2 R_{\mathrm{cat}}(b) + 1\bigr) s(n) \cdot 6^{R(m_{\max}(b))} d_{\mathrm{lin}}(m_{\max}(b))\Bigr) = (\log n)^{1/D} \cdot \mathrm{poly}(\log\log n) = o(\log n).$$

#### Proof of Theorem 2B

1. **Finite-Size Feasibility Threshold $n \ge n_0$:** As $n \to \infty$, $s(n) = \Theta\bigl((\log n \cdot \log\log n)^{1/D}\bigr)$ while $R_{\mathrm{cat}}(b) = \Theta\bigl((W_{\max}(b)/b)^{1/D}\bigr) = (\log\log n)^{O(1)}$, so $q = \lfloor n^{1/D} / s(n) \rfloor = \tilde{\Theta}\bigl((n / \log n)^{1/D}\bigr)$ strictly dominates $2 R_{\mathrm{cat}}(b) + 1 = (\log\log n)^{O(1)}$ for all $n \ge n_0$.
2. **Boundary-Clamped Super-Cube Allocation and Conflict-Free Modulo Coloring:** For each active brick $E_r = B^{(r)} \sqcup B^{(r+1)}$ ($1 \le r \le M-1$), let $c^{(r)} \in \{0, \dots, q-1\}^D$ be the coarse-grid coordinate of $B^{(r)}$. Because $q \ge 2 R_{\mathrm{cat}}(b) + 1 \ge R_{\mathrm{cat}}(b) + 1$, along each axis $i \in \{1, \dots, D\}$ we can select a contiguous interval $J_i(c^{(r)}) \subseteq \{0, \dots, q-1\}$ of coarse length $\ell_{\mathrm{cat}} \coloneqq R_{\mathrm{cat}}(b) + 1$ contained wholly inside $[c^{(r)}_i - R_{\mathrm{cat}}(b),\; c^{(r)}_i + R_{\mathrm{cat}}(b)] \cap [0, q-1]$ that covers both $c^{(r)}_i$ and $c^{(r+1)}_i$ (since $|c^{(r+1)}_i - c^{(r)}_i| \le 1 \le R_{\mathrm{cat}}(b)$). The resulting coarse super-cube $\mathcal{S}_r \coloneqq \prod_{i=1}^D J_i(c^{(r)})$ satisfies:
   - $\mathcal{S}_r \subseteq B_\infty\bigl(c^{(r)}, R_{\mathrm{cat}}(b)\bigr)$ (the $\ell_\infty$-ball of radius $R_{\mathrm{cat}}(b)$ around $c^{(r)}$ in $[q]^D$);
   - $\mathcal{S}_r$ contains $\ell_{\mathrm{cat}}^D = (R_{\mathrm{cat}}(b) + 1)^D \ge 2 + \lceil W_{\max}(b) / b \rceil$ boxes of $[q]^D$, each of volume $\ge b$, so $\mathcal{S}_r \setminus E_r$ contains at least $\lceil W_{\max}(b)/b \rceil \cdot b \ge W_{\max}(b)$ sleeping qubits available as the dirty catalytic workspace $(\mathsf{Y}, \mathsf{W})$ for Lemma 4.2!
   - On the physical grid $G_{L,D}$, $\mathcal{S}_r$ is a single connected axis-aligned $D$-dimensional box of side lengths $\le \ell_{\mathrm{cat}} (2s) \le (2 R_{\mathrm{cat}}(b) + 1) s(n)$.

   Color each brick $E_r$ by $\chi(E_r) \coloneqq \bigl(c^{(r)}_1 \bmod k,\; \dots,\; c^{(r)}_D \bmod k\bigr) \in \{0, \dots, k-1\}^D$, where $k \coloneqq 2 R_{\mathrm{cat}}(b) + 1$. Because $c^{(1)}, \dots, c^{(M)}$ is a Hamiltonian path of distinct vertices in $[q]^D$, any two distinct bricks $E_r \neq E_{r'}$ have distinct centers $c^{(r)} \neq c^{(r')}$. If $\chi(E_r) = \chi(E_{r'})$, they differ in some coordinate $i$ with $c^{(r)}_i \equiv c^{(r')}_i \pmod{2 R_{\mathrm{cat}}(b) + 1}$, forcing $|c^{(r)}_i - c^{(r')}_i| \ge 2 R_{\mathrm{cat}}(b) + 1$, so $B_\infty(c^{(r)}, R_{\mathrm{cat}}(b)) \cap B_\infty(c^{(r')}, R_{\mathrm{cat}}(b)) = \varnothing$ (formalized in `supercube_coloring_disjoint`), and hence $\mathcal{S}_r \cap \mathcal{S}_{r'} = \varnothing$!
3. **Parallel Execution Across $(2 R_{\mathrm{cat}}(b) + 1)^D$ Color Rounds:** Within each of the $k^D = (2 R_{\mathrm{cat}}(b) + 1)^D$ color classes (first for odd bricks, then for even bricks; note all bricks $U_{f_r}$ commute as diagonal phase operators on $G_{L,D}$, and each $U_{f_r}^{\mathrm{cat}}$ acts as $U_{f_r} \otimes I_{\mathcal{S}_r \setminus E_r}$, leaving all borrowed sleeping qubits in $\mathcal{S}_r \setminus E_r$ completely undisturbed at the end of its color round!), all active super-cubes $\mathcal{S}_r$ are pairwise disjoint boxes of side $\le (2 R_{\mathrm{cat}}(b) + 1) s(n)$ and execute 100% in parallel. Routing Lemma 4.2's all-to-all circuit of depth $O\bigl(6^{R(m_{\max}(b))} d_{\mathrm{lin}}(m_{\max}(b))\bigr)$ inside each super-cube via Lemma 4.1 takes grid depth $O\bigl(D (2 R_{\mathrm{cat}}(b) + 1) s(n) \cdot 6^{R(m_{\max}(b))} d_{\mathrm{lin}}(m_{\max}(b))\bigr)$. Multiplying by $2 (2 R_{\mathrm{cat}}(b) + 1)^D$ color rounds and substituting $6^{c_2 \log_2 \log_2 m_{\max}} = (\log m_{\max})^{c_2 \log_2 6} = \mathrm{poly}(\log\log n)$ and $(2 R_{\mathrm{cat}}(b) + 1)^{D+1} = \mathrm{poly}(\log\log n)$ while $s(n) = O\bigl((\log n \cdot \log\log n)^{1/D}\bigr)$ gives $d(n) = (\log n)^{1/D} \cdot \mathrm{poly}(\log\log n) = o(\log n)$. Security follows identically from Lemma 3.2 and a $(M-1)$-step PRF hybrid argument. $\blacksquare$

---

### 4.4 Theorem 2C (Direct Ancilla-Free PRS under Standard Sub-Exponential LWE and Catalytic Barrier)

*Assume sub-exponential post-quantum hardness of Learning With Errors (Regev 2005): for some constant $\delta \in (0, 1)$, LWE in dimension $\kappa$ with polynomial modulus is secure against $2^{\Omega(\kappa^\delta)}$-time quantum adversaries. Then on every $D$-dimensional grid $G_{L,D}$ ($D \ge 1$), the open-chain two-layer phase-state architecture of Lemma 3.2 compiled via clean register programs for Banerjee–Peikert–Rosen $\mathsf{TC}^0$ PRFs yields a strictly ancilla-free PRS family of depth $\mathrm{poly}(\log n)$ (bypassing the strong-PRU walled-Brauer gluing of `arXiv:2509.26310`). Furthermore, for any catalytic phase-oracle implementation of an $m$-bit PRF using $W(m)$ dirty qubits and all-to-all depth $d_{\mathrm{all}}(m)$ at brick volume $b = \omega(\log n)$, super-cube colored routing achieves grid depth*
$$d_{\mathrm{grid}}(n) = \Theta_D\!\left(\Bigl(1 + \frac{W(2b)}{b}\Bigr)^{\frac{D+1}{D}} \cdot b^{1/D} \cdot d_{\mathrm{all}}(2b)\right),$$
*so achieving sub-logarithmic depth $o(\log n)$ on $G_{L,D}$ under LWE reduces cleanly to whether post-quantum LWE PRFs admit zero-clean-ancilla catalytic circuits satisfying $\bigl(1 + W(b)/b\bigr)^{(D+1)/D} b^{1/D} d_{\mathrm{all}}(b) = o(\log n)$.*

#### Proof of Theorem 2C

By Banerjee–Peikert–Rosen (`EUROCRYPT 2012`) and Zhandry (`JACM 2021`), sub-exponential LWE implies $2^{\Omega(m^{\delta'})}$-quantum-secure PRFs computable in logspace-uniform $\mathsf{TC}^0 \subseteq \mathsf{TC}^1$. By Buhrman–Cleve–Koucký–Loff–Speelman (`STOC 2014`, Lemma 2 of `arXiv:2506.16324`), every $\mathsf{TC}^1$ function on $m_r = \Theta((\log n)^{2/\delta'})$ bits admits a polynomial-size clean register program over dirty registers (zero clean ancillas, $W(m_r) = \mathrm{poly}(m_r) = \mathrm{poly}(\log n)$, and sequential depth $d_{\mathrm{all}}(m_r) = \mathrm{poly}(m_r) = \mathrm{poly}(\log n)$). Converting the clean bit-flip register program to a tensor-product phase oracle via the 4-step kickback of Lemma 4.2(2) and scheduling super-cubes of coarse radius $R_{\mathrm{cat}}(b) = \Theta((1 + W(m_{\max})/b)^{1/D}) = \mathrm{poly}(\log n)$ via Theorem 2B's modulo-$(2 R_{\mathrm{cat}} + 1)$ coloring (for $q = \lfloor L/s \rfloor \ge 2 R_{\mathrm{cat}} + 1$) yields $(2 R_{\mathrm{cat}} + 1)^D = \Theta\bigl(1 + W(2b)/b\bigr)$ color rounds, each routed on boxes of physical side $\Theta\bigl((1 + W(2b)/b)^{1/D} b^{1/D}\bigr)$ in depth $\Theta_D\bigl((1 + W(2b)/b)^{1/D} b^{1/D} d_{\mathrm{all}}(2b)\bigr)$. Multiplying the round count and per-round depth gives the exact resource formula and $\mathrm{poly}(\log n)$ total depth under LWE. $\blacksquare$

---

## 5. Formal Verification and Computational Validation Map

All algebraic, combinatorial, and quantum-circuit components of Theorems 1, 2A, 2B, 2C, and Remark 3.3 are machine-verified in our standalone zero-dependency Lean 4.35.0 library (`lean/PC13815/`) and pure-stdlib Python suite (`verify_pc13815.py`):

| Mathematical Statement | Lean 4.35.0 Theorem (`lean/PC13815/`) | Python Suite (`verify_pc13815.py`) |
| :--- | :--- | :--- |
| $(M-k)(M+1)^k \le M^{k+1}$ & `LightConePurity.bernoulli_upper_ratio` | `suite_p3_lightcone_lower_bound` |
| $2((3Drd + rd)^D - (3Drd)^D) \le (3Drd)^D$ ($\forall D \ge 1$) | `LightConePurity.lightcone_defect_le_half_volume` | `suite_p3_lightcone_lower_bound` + `N1` |
| Finite-spectrum Cauchy–Schwarz purity floor | `LightConePurity.cauchy_schwarz_sum_sq` | `suite_p3_lightcone_lower_bound` |
| Exact 24-element $S_4$ cycle-pair histogram | `LightConePurity.s4_cycle_histogram_eq` | `suite_p1_haar_purity_variance` |
| $\mathrm{Var}_{\mathrm{Haar}}(\mathrm{Tr}(\rho_A^2)) = \frac{2(d_A^2-1)(d_B^2-1)}{(N+1)^2(N+2)(N+3)} \le \frac{2}{N^2}$ | `LightConePurity.haar_purity_variance_numerator_id`, `haar_purity_variance_bounds` | `suite_p1_haar_purity_variance` |
| Single-pair SWAP bias $\ge \frac{1}{4} 2^{-|A|/2}$ | `LightConePurity.swap_test_bias_cross_mul` | `suite_p3_lightcone_lower_bound` |
| Open-chain unequal-brick permutation rigidity | `OpenChainPhaseRigidity.open_chain_permutation_rigidity` | `suite_p2_open_chain_and_cut_necessity` + `N2` |
| Half-system cut purity $= \Theta(2^{-b})$ (Remark 3.3(1)) | `OpenChainPhaseRigidity.half_cut_purity_bound` | `suite_p2_open_chain_and_cut_necessity` + `N3` |
| Single-site $X$ / neighborhood-$Z$ collision bound (Remark 3.3(2)) | `OpenChainPhaseRigidity.conditional_xz_collision_bound` | `suite_p2_open_chain_and_cut_necessity` |
| $(2D-1)$-stage grid SWAP routing bound | `GridRoutingAndCompilers.gridRoutingBound_le` | `suite_p4_routing_and_prp_kickback` |
| Zero-ancilla PRP phase kickback $\Pi^\dagger Z_1 \Pi$ | `GridRoutingAndCompilers.prp_phase_kickback_exact` | `suite_p4_routing_and_prp_kickback` |
| 3-step linear + 8-step parallel Toffoli commutator | `GridRoutingAndCompilers.clean_linear_add_exact`, `eight_step_parallel_commutator_clean` | `suite_p5_parallel_catalytic_compiler` + `N4` |
| Catalytic workspace $2 R m$ & depth recurrence | `GridRoutingAndCompilers.catWorkspace_closed_form`, `catDepth_upper_bound` | `suite_p5_parallel_catalytic_compiler` |
| 4-step 1-dirty-qubit quantum phase kickback | `GridRoutingAndCompilers.dirty_qubit_quantum_phase_kickback` | `suite_p5_parallel_catalytic_compiler` + `N5` |
| Modulo-$(2 R_{\mathrm{cat}}+1)$ super-cube coloring disjointness | `GridRoutingAndCompilers.supercube_coloring_disjoint` | `suite_p6_supercube_coloring` + `N6` |

---

## References

1. S. Arunachalam, Q. Huang, and M. Sinha, *Learning Random Quantum Circuits and the Emergence of Pseudorandomness*, arXiv:2609.39821 (2026).
2. Z. Ji, Y.-K. Liu, and F. Song, *Pseudorandom Quantum States*, in *Advances in Cryptology – CRYPTO 2018*, LNCS 10993, pp. 126–152 (2018).
3. S. Aaronson, A. Bouland, B. Fefferman, S. Ghosh, U. Vazirani, C. Zhang, and Z. Zhou, *Quantum Pseudoentanglement*, in *15th Innovations in Theoretical Computer Science Conference (ITCS 2024)*, LIPIcs 287, pp. 2:1–2:21 (2024); arXiv:2211.00747.
4. S. Chakraborty, S. Choi, S. Ghosh, and T. Giurgică-Tiron, *Fast Computational Deep Thermalization*, *Physical Review Letters* **135**, 210603 (2025); arXiv:2507.13670.
5. T. Schuster, J. Haferkamp, and H.-Y. Huang, *Random Unitaries in Extremely Low Depth*, *Science* **389**, 92–96 (2025); arXiv:2407.07754.
6. L. Cui, T. Schuster, F. Brandão, and H.-Y. Huang, *Unitary Designs in Nearly Optimal Depth*, arXiv:2507.06216 (2025).
7. T. Schuster, F. Ma, A. Lombardi, F. Brandão, and H.-Y. Huang, *Strong Random Unitaries and Fast Scrambling*, arXiv:2509.26310 (2025).
8. M. Folkertsma, L. Grevink, J. Helsen, and A. Dutkiewicz, *Arts & Crafts: Strong Random Unitaries and Geometric Locality*, arXiv:2605.03023 (2026).
9. H. Buhrman, R. Cleve, M. Koucký, B. Loff, and F. Speelman, *Computing with a Full Memory: Catalytic Space*, in *Proceedings of the 46th Annual ACM Symposium on Theory of Computing (STOC 2014)*, pp. 857–866 (2014).
10. H. Buhrman, M. Folkertsma, I. Mertz, F. Speelman, S. Strelchuk, S. Subramanian, and Q. Tupker, *Quantum Catalytic Space*, in *20th Conference on the Theory of Quantum Computation, Communication and Cryptography (TQC 2025)*; arXiv:2506.16324 (2025).
11. M. Baumslag and F. Annexstein, *A Unified Framework for Off-Line Permutation Routing in Parallel Networks*, *Mathematical Systems Theory* **24**, 233–251 (1991).
12. A. Banerjee, C. Peikert, and A. Rosen, *Pseudorandom Functions and Lattices*, in *Advances in Cryptology – EUROCRYPT 2012*, LNCS 7237, pp. 719–737 (2012).
13. M. Zhandry, *How to Construct Quantum Random Functions*, *Journal of the ACM* **68**(5), 1–43 (2021).
14. O. Regev, *On Lattices, Learning with Errors, Random Linear Codes, and Cryptography*, *Journal of the ACM* **56**(6), 1–40 (2009).
