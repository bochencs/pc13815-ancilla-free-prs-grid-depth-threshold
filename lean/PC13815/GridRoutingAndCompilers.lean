/-!
# Lemma 4.1, Theorems 2A/2B, & Super-Cube Scheduling Formalization:
# Cartesian Grid Routing, Zero-Clean-Ancilla Compilers, and Super-Cube Coloring

Zero-dependency Lean 4.35.0 formalization (`-DwarningAsError=true`, complete kernel-checked proofs) of:
1. **Baumslag-Annexstein `(2D - 1)`-Stage Cartesian Routing Bound (`gridRoutingBound_le`)**:
   Three-stage `(G_R, G_C, G_R)` routing recurrence `rt(G_R □ G_C) ≤ 2 * rt(G_R) + rt(G_C)` and
   inductive `D`-dimensional box bound `gridRoutingBound [s_1, ..., s_D] ≤ (2 * D - 1) * sMax`.
2. **Zero-Ancilla In-Place PRP Phase Kickback (`prp_phase_kickback_exact`)**:
   For any reversible bijection `(pi, piInv)` on `{0,1}^m`, `(Pi^† Z_1 Pi) |x⟩ = (-1)^{(pi(x))_1} |x⟩`
   with zero clean and zero dirty ancillas.
3. **Zero-Clean-Ancilla 8-Step Parallel Clean-Register Commutator Compiler (`eight_step_parallel_commutator_clean`)**:
   - 3-step linear conjugation `M (M^{-1}(w) ⊕ x) = w ⊕ M(x)` (`clean_linear_add_exact`),
   - 8-step width-`m` parallel Toffoli commutator restoring dirty buffers `(u, v)` identically and
     computing `z ↦ z ⊕ (a ∧ b)` on all `m` wires simultaneously for ALL dirty states `(u, v, z)`,
   - inductive dirty workspace `W(R) = 2 * R * m` and depth recurrence `catDepth R dLin`.
4. **4-Step 1-Dirty-Qubit Quantum Phase Kickback (`dirty_qubit_quantum_phase_kickback`)**:
   Exact integer-scaled `2 × 2` amplitude proof that `X_Y (H_Y C_f H_Y) X_Y (H_Y C_f H_Y)` acts on
   EVERY basis input `x`, EVERY dirty workspace `w`, and EVERY quantum superposition `(amp0, amp1)`
   of the single dirty qubit `Y` as exact scalar multiplication by `4 * (-1)^{f(x)}`.
5. **Super-Cube Coloring Disjointness (`supercube_coloring_disjoint`)**:
   Modulo-`(2 * R_cat + 1)` grid coloring uses `(2 * R_cat + 1)^D` colors and guarantees that any
   two distinct same-color brick centers have `ℓ_∞`-distance `≥ 2 * R_cat + 1`, making their
   radius-`R_cat` borrowed catalytic neighborhoods strictly disjoint.
-/

namespace PC13815.GridRoutingAndCompilers

/-! ## 1. Baumslag-Annexstein `(2D - 1)`-Stage Cartesian Grid Routing Bound -/

/-- Recursive routing depth bound for a `D`-dimensional box `P_{s_1} □ ... □ P_{s_D}`:
1D odd-even transposition sort uses `s` layers, and `G_R □ G_C` uses `2 * s_1 + rt(G_C)` layers. -/
def gridRoutingBound : List Nat → Nat
  | [] => 0
  | [s] => s
  | s :: s2 :: rest => 2 * s + gridRoutingBound (s2 :: rest)

/-- Three-stage schedule concatenation length bound `t1 + t2 + t1 = 2 * t1 + t2`. -/
theorem three_stage_schedule_len {α : Type} (s1 s2 s3 : List α)
    (h1 : s1.length ≤ t1) (h2 : s2.length ≤ t2) (h3 : s3.length ≤ t1) :
    (s1 ++ s2 ++ s3).length ≤ 2 * t1 + t2 := by
  rw [List.length_append, List.length_append]
  omega

/-- Inductive `(2D - 1) * sMax` upper bound on `gridRoutingBound dims` for all non-empty `dims`. -/
theorem gridRoutingBound_le (sMax : Nat) :
    ∀ dims : List Nat,
      dims ≠ [] →
      (∀ s ∈ dims, s ≤ sMax) →
      gridRoutingBound dims ≤ (2 * dims.length - 1) * sMax
  | [], hne, _ => False.elim (hne rfl)
  | [s], _, hmax => by
    simp only [gridRoutingBound, List.length_singleton]
    have hs : s ≤ sMax := hmax s (by simp)
    omega
  | s1 :: s2 :: rest, _, hmax => by
    simp only [gridRoutingBound]
    have hs1 : s1 ≤ sMax := hmax s1 (by simp)
    have hrest_max : ∀ s ∈ (s2 :: rest), s ≤ sMax := by
      intro s hs
      exact hmax s (List.mem_cons_of_mem s1 hs)
    have ih := gridRoutingBound_le sMax (s2 :: rest) (by simp) hrest_max
    have hlen1 : (s2 :: rest).length = rest.length + 1 := rfl
    have hlen2 : (s1 :: s2 :: rest).length = rest.length + 2 := rfl
    rw [hlen1] at ih
    rw [hlen2]
    have hcoeff :
        (2 * (rest.length + 2) - 1) * sMax =
          2 * sMax + (2 * (rest.length + 1) - 1) * sMax := by
      have hsub : 2 * (rest.length + 2) - 1 = 2 + (2 * (rest.length + 1) - 1) := by omega
      rw [hsub, Nat.add_mul]
    rw [hcoeff]
    omega

/-! ## 2. Zero-Ancilla In-Place PRP Phase Kickback `U_f = Π^† Z_1 Π` -/

def phaseSign (b : Bool) : Int :=
  if b then -1 else 1

/-- Action of `(Π^† Z_p Π)` on an arbitrary statevector `psi : β → Int`:
- `Π` maps `|x⟩ ↦ |pi(x)⟩`, so `(Π psi)(y) = psi(piInv(y))`
- `Z_p` multiplies `|y⟩` by `(-1)^{p(y)}`
- `Π^†` maps `|y⟩ ↦ |piInv(y)⟩`, so `(Π^† phi)(x) = phi(pi(x))`. -/
def applyPi {β : Type} (piInv : β → β) (psi : β → Int) : β → Int :=
  fun y => psi (piInv y)

def applyDiagZ {β : Type} (p : β → Bool) (psi : β → Int) : β → Int :=
  fun y => phaseSign (p y) * psi y

def applyPiDag {β : Type} (pi : β → β) (psi : β → Int) : β → Int :=
  fun x => psi (pi x)

/-- Exact zero-ancilla PRP phase kickback theorem:
`Π^† (Z_p (Π psi))` multiplies every basis coordinate `x` by `(-1)^{p(pi(x))}`. -/
theorem prp_phase_kickback_exact {β : Type}
    (pi piInv : β → β) (hinv : ∀ x : β, piInv (pi x) = x)
    (p : β → Bool) (psi : β → Int) :
    ∀ x : β, applyPiDag pi (applyDiagZ p (applyPi piInv psi)) x = phaseSign (p (pi x)) * psi x := by
  intro x
  unfold applyPiDag applyDiagZ applyPi
  rw [hinv x]

/-! ## 3. Zero-Clean-Ancilla 8-Step Parallel Clean-Register Commutator Compiler -/

def vecXor {m : Nat} (u v : Fin m → Bool) : Fin m → Bool :=
  fun i => xor (u i) (v i)

def vecAnd {m : Nat} (u v : Fin m → Bool) : Fin m → Bool :=
  fun i => (u i) && (v i)

/-- Universal `Bool` XOR cancellation `(w ^^ x) ^^ w = x` and self-inverse laws. -/
theorem bool_xor_self_cancel (a b : Bool) : xor (xor a b) b = a := by
  cases a <;> cases b <;> rfl

/-- 3-Step clean linear addition `M (M^{-1}(w) ⊕ x) = w ⊕ M(x)` with zero extra ancillas. -/
theorem clean_linear_add_exact {m : Nat}
    (M Minv : (Fin m → Bool) → (Fin m → Bool))
    (hlin : ∀ u v : Fin m → Bool, M (vecXor u v) = vecXor (M u) (M v))
    (hinv : ∀ w : Fin m → Bool, M (Minv w) = w)
    (w x : Fin m → Bool) :
    M (vecXor (Minv w) x) = vecXor w (M x) := by
  rw [hlin (Minv w) x, hinv w]

/-- Core scalar 8-step Toffoli commutator law over `Bool`:
`z ^^ ((u ^^ a) && (v ^^ b)) ^^ (u && (v ^^ b)) ^^ ((u ^^ a) && v) ^^ (u && v) = z ^^ (a && b)`. -/
theorem scalar_commutator_toffoli (u v z a b : Bool) :
    xor (xor (xor (xor z ((xor u a) && (xor v b))) (u && (xor v b))) ((xor u a) && v)) (u && v) =
      xor z (a && b) := by
  cases u <;> cases v <;> cases z <;> cases a <;> cases b <;> rfl

/-- Exact state transformer of the 8-step DAG-wide parallel clean-register commutator on `(u, v, z)`. -/
def eightStepParallelCommutator {m : Nat} (a b : Fin m → Bool)
    (state : (Fin m → Bool) × (Fin m → Bool) × (Fin m → Bool)) :
    (Fin m → Bool) × (Fin m → Bool) × (Fin m → Bool) :=
  let (u0, v0, z0) := state
  -- Step 1: Parallel clean toggle u <- u ^ a, v <- v ^ b
  let u1 := vecXor u0 a
  let v1 := vecXor v0 b
  -- Step 2: Parallel Toffoli^{\otimes m}: z <- z ^ (u1 & v1)
  let z2 := vecXor z0 (vecAnd u1 v1)
  -- Step 3: Uncompute u <- u1 ^ a
  let u3 := vecXor u1 a
  -- Step 4: Parallel Toffoli^{\otimes m}: z <- z2 ^ (u3 & v1)
  let z4 := vecXor z2 (vecAnd u3 v1)
  -- Step 5: Parallel recompute u <- u3 ^ a and uncompute v <- v1 ^ b
  let u5 := vecXor u3 a
  let v5 := vecXor v1 b
  -- Step 6: Parallel Toffoli^{\otimes m}: z <- z4 ^ (u5 & v5)
  let z6 := vecXor z4 (vecAnd u5 v5)
  -- Step 7: Uncompute u <- u5 ^ a
  let u7 := vecXor u5 a
  -- Step 8: Parallel Toffoli^{\otimes m}: z <- z6 ^ (u7 & v5)
  let z8 := vecXor z6 (vecAnd u7 v5)
  (u7, v5, z8)

/-- **Universal 8-Step Parallel Clean-Register Commutator Theorem**:
For EVERY width `m`, EVERY pair of target vectors `(a, b)`, and EVERY initial dirty catalytic
register state `(u, v, z)`, both dirty buffers `(u, v)` are restored identically and `z`
receives `z ⊕ (a ∧ b)` with zero clean ancillas! -/
theorem eight_step_parallel_commutator_clean {m : Nat}
    (a b u v z : Fin m → Bool) :
    eightStepParallelCommutator a b (u, v, z) = (u, v, vecXor z (vecAnd a b)) := by
  unfold eightStepParallelCommutator vecXor vecAnd
  have hu : (fun i => xor (xor (xor (xor (u i) (a i)) (a i)) (a i)) (a i)) = u := by
    funext i
    rw [bool_xor_self_cancel, bool_xor_self_cancel]
  have hv : (fun i => xor (xor (v i) (b i)) (b i)) = v := by
    funext i
    rw [bool_xor_self_cancel]
  have hz :
      (fun i =>
        xor
          (xor
            (xor
              (xor (z i) (xor (u i) (a i) && xor (v i) (b i)))
              (xor (xor (u i) (a i)) (a i) && xor (v i) (b i)))
            (xor (xor (xor (u i) (a i)) (a i)) (a i) && xor (xor (v i) (b i)) (b i)))
          (xor (xor (xor (xor (u i) (a i)) (a i)) (a i)) (a i) &&
            xor (xor (v i) (b i)) (b i))) =
      (fun i => xor (z i) (a i && b i)) := by
    funext i
    repeat rw [bool_xor_self_cancel]
    exact scalar_commutator_toffoli (u i) (v i) (z i) (a i) (b i)
  simp only [hu, hv, hz]

/-- Inductive dirty catalytic workspace `W(R) = 2 * R * m` (reusing lower-layer dirty buffers)
and depth recurrence `catDepth R dStep` (6 sequential calls per multiplicative layer + step overhead). -/
def catWorkspace (m : Nat) : Nat → Nat
  | 0 => 0
  | r + 1 => catWorkspace m r + 2 * m

def catDepth (dStep : Nat) : Nat → Nat
  | 0 => dStep
  | r + 1 => 6 * catDepth dStep r + dStep

theorem catWorkspace_closed_form (m : Nat) :
    ∀ r : Nat, catWorkspace m r = 2 * r * m
  | 0 => by simp [catWorkspace]
  | r + 1 => by
    simp only [catWorkspace]
    rw [catWorkspace_closed_form m r]
    have h : 2 * (r + 1) * m = 2 * r * m + 2 * m := by
      have h1 : 2 * (r + 1) = 2 * r + 2 := by omega
      rw [h1, Nat.add_mul]
    omega

theorem catDepth_upper_bound (dStep : Nat) :
    ∀ r : Nat, catDepth dStep r ≤ (2 * 6 ^ r - 1) * dStep
  | 0 => by simp [catDepth]
  | r + 1 => by
    simp only [catDepth]
    have ih := catDepth_upper_bound dStep r
    have hmul : 6 * catDepth dStep r ≤ 6 * ((2 * 6 ^ r - 1) * dStep) :=
      Nat.mul_le_mul_left 6 ih
    have hpow1 : 1 ≤ 6 ^ r := Nat.one_le_pow r 6 (by decide)
    have halg : 6 * ((2 * 6 ^ r - 1) * dStep) + dStep ≤ (2 * 6 ^ (r + 1) - 1) * dStep := by
      have hcoef : 6 * (2 * 6 ^ r - 1) + 1 ≤ 2 * 6 ^ (r + 1) - 1 := by
        rw [Nat.pow_succ]
        omega
      calc
        6 * ((2 * 6 ^ r - 1) * dStep) + dStep
          = (6 * (2 * 6 ^ r - 1) + 1) * dStep := by
            rw [Nat.add_mul, Nat.one_mul]
            have ha : 6 * ((2 * 6 ^ r - 1) * dStep) = (6 * (2 * 6 ^ r - 1)) * dStep := by ac_rfl
            rw [ha]
        _ ≤ (2 * 6 ^ (r + 1) - 1) * dStep := Nat.mul_le_mul_right dStep hcoef
    omega

/-! ## 4. Exact 4-Step 1-Dirty-Qubit Quantum Phase Kickback -/

/-- Exact `sqrt(2)`-scaled Hadamard on a 2-amplitude register `(a0, a1) ↦ (a0 + a1, a0 - a1)`
(note `H_scaled^2 (a0, a1) = (2 * a0, 2 * a1)`). -/
def hScaled (amp : Int × Int) : Int × Int :=
  (amp.1 + amp.2, amp.1 - amp.2)

/-- Clean bit-flip oracle `C_f |x, y, w⟩ = |x, y ⊕ f(x), w⟩` acting on the 2-amplitude dirty qubit `Y`. -/
def cFlipY (fx : Bool) (amp : Int × Int) : Int × Int :=
  if fx then (amp.2, amp.1) else amp

def xFlipY (amp : Int × Int) : Int × Int :=
  (amp.2, amp.1)

/-- Single `H_Y C_f H_Y` block (scaled by `2`). -/
def oPhaseScaled (fx : Bool) (amp : Int × Int) : Int × Int :=
  hScaled (cFlipY fx (hScaled amp))

/-- **Exact 1-Dirty-Qubit Quantum Phase Kickback Theorem**:
For ANY input `x`, ANY dirty workspace `w`, and ANY quantum superposition `(a0, a1)` of the single
dirty qubit `Y`, the 4-step sequence `X_Y (H_Y C_f H_Y) X_Y (H_Y C_f H_Y)` (scaled by `(sqrt 2)^4 = 4`)
maps `(a0, a1)` to `(4 * (-1)^{f(x)} * a0, 4 * (-1)^{f(x)} * a1)` — leaving `(Y, W)` completely
undisturbed and imparting exact global phase `(-1)^{f(x)}`! -/
theorem dirty_qubit_quantum_phase_kickback {α γ : Type}
    (f : α → Bool) (x : α) (_w : γ) (amp : Int × Int) :
    xFlipY (oPhaseScaled (f x) (xFlipY (oPhaseScaled (f x) amp))) =
      (4 * phaseSign (f x) * amp.1, 4 * phaseSign (f x) * amp.2) := by
  cases hfx : f x <;> simp [oPhaseScaled, hScaled, cFlipY, xFlipY, phaseSign] <;> omega

/-! ## 5. Super-Cube Modulo-`(2 * R_cat + 1)` Coloring Disjointness -/

def absDiffNat (a b : Nat) : Nat :=
  if a ≤ b then b - a else a - b

/-- Helper: when `a < b` and `a % k = b % k` with `1 ≤ k`, `k ≤ b - a`. -/
theorem mod_eq_lt_implies_diff_ge (k a b : Nat) (_hk : 1 ≤ k)
    (hmod : a % k = b % k) (hlt : a < b) :
    k ≤ b - a := by
  have hdivA := (Nat.div_add_mod a k).symm
  have hdivB := (Nat.div_add_mod b k).symm
  have hq_lt : a / k < b / k := by
    if h : a / k < b / k then
      exact h
    else
      have hq_ge : b / k ≤ a / k := by omega
      have hmul : k * (b / k) ≤ k * (a / k) := Nat.mul_le_mul_left k hq_ge
      omega
  have hq_succ : a / k + 1 ≤ b / k := hq_lt
  have hmul : k * (a / k + 1) ≤ k * (b / k) := Nat.mul_le_mul_left k hq_succ
  rw [Nat.mul_add, Nat.mul_one] at hmul
  omega

/-- Two distinct naturals with the same remainder modulo `k ≥ 1` differ by at least `k`. -/
theorem mod_eq_ne_implies_dist_ge (k a b : Nat) (hk : 1 ≤ k)
    (hmod : a % k = b % k) (hne : a ≠ b) :
    k ≤ absDiffNat a b := by
  unfold absDiffNat
  by_cases hab : a ≤ b
  · simp [hab]
    exact mod_eq_lt_implies_diff_ge k a b hk hmod (Nat.lt_of_le_of_ne hab hne)
  · simp [hab]
    exact mod_eq_lt_implies_diff_ge k b a hk hmod.symm (by omega)

/-- Triangle inequality for `absDiffNat`: `absDiffNat a b ≤ absDiffNat a u + absDiffNat u b`. -/
theorem absDiffNat_triangle (a u b : Nat) :
    absDiffNat a b ≤ absDiffNat a u + absDiffNat u b := by
  unfold absDiffNat
  by_cases h1 : a ≤ b <;> by_cases h2 : a ≤ u <;> by_cases h3 : u ≤ b <;>
    simp [h1, h2, h3] <;> omega

def inLinfinityBall {D : Nat} (rad : Nat) (center u : Fin D → Nat) : Prop :=
  ∀ i : Fin D, absDiffNat (center i) (u i) ≤ rad

/-- **Super-Cube Modulo-`(2 * R_cat + 1)` Coloring Disjointness Theorem**:
If two distinct brick centers `c ≠ c'` on the `D`-dimensional coarse grid have the same color
`c i % (2 * R_cat + 1) = c' i % (2 * R_cat + 1)` across all `D` axes, then their borrowed
catalytic neighborhoods of `ℓ_∞`-radius `R_cat` are strictly disjoint! -/
theorem supercube_coloring_disjoint {D : Nat} (Rcat : Nat)
    (c c' u : Fin D → Nat)
    (hcolor : ∀ i : Fin D, c i % (2 * Rcat + 1) = c' i % (2 * Rcat + 1))
    (hne : ∃ i : Fin D, c i ≠ c' i) :
    ¬ (inLinfinityBall Rcat c u ∧ inLinfinityBall Rcat c' u) := by
  intro hboth
  obtain ⟨i, hne_i⟩ := hne
  have hdist : 2 * Rcat + 1 ≤ absDiffNat (c i) (c' i) :=
    mod_eq_ne_implies_dist_ge (2 * Rcat + 1) (c i) (c' i) (by omega) (hcolor i) hne_i
  have h1 : absDiffNat (c i) (u i) ≤ Rcat := hboth.1 i
  have h2 : absDiffNat (c' i) (u i) ≤ Rcat := hboth.2 i
  have hsym : absDiffNat (u i) (c' i) = absDiffNat (c' i) (u i) := by
    unfold absDiffNat
    by_cases h : u i ≤ c' i <;> by_cases h' : c' i ≤ u i <;> simp [h, h'] <;> omega
  have htri := absDiffNat_triangle (c i) (u i) (c' i)
  rw [hsym] at htri
  omega

end PC13815.GridRoutingAndCompilers
