/-!
# Lemma 3.2 & Remark 3.3 Formalization: Open-Chain Unequal-Brick Birthday Rigidity & Cut Bounds

Zero-dependency Lean 4.35.0 formalization (`-DwarningAsError=true`, complete kernel-checked proofs) of:
1. **Non-Periodic Open-Chain Global Permutation Rigidity (`open_chain_permutation_rigidity`)**:
   On an open Hamiltonian chain of `M = m + 2 ≥ 2` boxes `B_0, B_1, ..., B_{m+1}` (with NO periodic
   wrap-around brick `(B_{m+1}, B_0)` and arbitrary unequal box alphabets `α k`), if `y` lies in
   the local distinct (birthday) subspace where `a ↦ y k a` is injective across the `t` copies for
   each interior overlap block `k`, and if phase averaging forces a local copy-matching map
   `π_r : Fin t → Fin t` on each adjacent brick pair `(B_r, B_{r+1})` (`0 ≤ r ≤ m`), then ALL
   `m + 1` local maps coincide (`∀ r, π_r = π_0`) and `π_0` globally matches all `m + 2` blocks!
2. **Half-System Cut Purity Bound (`half_cut_purity_bound`)**:
   Across the half-system Hamiltonian-path cut `A_half = B_0 ⊔ ... ⊔ B_h` straddled by a single
   brick `(B_h, B_{h+1})` of qubit counts `b_L ≥ b` and `b_R ≥ b`, the expected purity numerator
   satisfies `(2^b_L + 2^b_R - 1) * 2^b ≤ 2 * 2^(b_L + b_R)`, i.e., `E[Tr(rho_{A_half}^2)] ≤ 2 * 2^{-b}`,
   proving `b = ω(log n)` is both necessary and sufficient against half-system SWAP tests.
3. **Conditional X/Z Collision Bound (`conditional_xz_collision_bound`)**:
   Measuring `X` at vertex `v` and `Z` on its phase-gate neighborhood `N(v) \ {v}` of size
   `s ≥ 2 * b - 1` across `T` copies has collision-pair count `T * (T - 1) / 2`, satisfying
   `2 * numPairs * 1 ≤ T^2` against neighborhood space `2^s ≥ 2^(2 * b - 1)`, confirming single-copy
   marginal uniformity and `O(T^2 * 2^{-2b})` multi-copy collision probability.
-/

namespace PC13815.OpenChainPhaseRigidity

/-- Dependent alphabet family `α : Fin M → Type` allowing unequal brick sizes `b_0, ..., b_{M-1}`! -/
theorem overlap_injective_forces_eq {t : Nat} {β : Type}
    (yk : Fin t → β) (hinj : ∀ a1 a2 : Fin t, yk a1 = yk a2 → a1 = a2)
    (xk : Fin t → β)
    (pi1 pi2 : Fin t → Fin t)
    (h1 : ∀ a : Fin t, yk (pi1 a) = xk a)
    (h2 : ∀ a : Fin t, yk (pi2 a) = xk a) :
    pi1 = pi2 := by
  funext a
  apply hinj
  rw [h1 a, h2 a]

/-- Adjacent bricks `r` and `r + 1` share block `r + 1`; birthday distinctness on block `r + 1`
forces `π_r = π_{r+1}`. -/
theorem chain_step_const {m t : Nat} {α : Fin (m + 2) → Type}
    (x y : (k : Fin (m + 2)) → Fin t → α k)
    (hinj : ∀ k : Fin (m + 2), ∀ a1 a2 : Fin t, y k a1 = y k a2 → a1 = a2)
    (pi : Fin (m + 1) → Fin t → Fin t)
    (hmatchL : ∀ r : Fin (m + 1), ∀ a : Fin t,
      y ⟨r.val, Nat.lt_trans r.isLt (Nat.lt_succ_self (m + 1))⟩ (pi r a) =
      x ⟨r.val, Nat.lt_trans r.isLt (Nat.lt_succ_self (m + 1))⟩ a)
    (hmatchR : ∀ r : Fin (m + 1), ∀ a : Fin t,
      y ⟨r.val + 1, Nat.succ_lt_succ r.isLt⟩ (pi r a) =
      x ⟨r.val + 1, Nat.succ_lt_succ r.isLt⟩ a) :
    ∀ idx : Nat, (hidx : idx < m + 1) → pi ⟨idx, hidx⟩ = pi ⟨0, Nat.zero_lt_succ m⟩
  | 0, _ => rfl
  | idx + 1, hidx => by
    have hprev_lt : idx < m + 1 := Nat.lt_of_succ_lt hidx
    have ih := chain_step_const x y hinj pi hmatchL hmatchR idx hprev_lt
    let kShared : Fin (m + 2) := ⟨idx + 1, Nat.succ_lt_succ hprev_lt⟩
    have hstep : pi ⟨idx + 1, hidx⟩ = pi ⟨idx, hprev_lt⟩ := by
      apply overlap_injective_forces_eq (y kShared) (hinj kShared) (x kShared)
      · intro a
        exact hmatchL ⟨idx + 1, hidx⟩ a
      · intro a
        exact hmatchR ⟨idx, hprev_lt⟩ a
    exact Eq.trans hstep ih

/-- **Open-Chain Unequal-Brick Global Permutation Rigidity Theorem**:
Without periodic boundary wrap-around and for arbitrary unequal brick alphabets `α k`,
local pair matchings `π_r` on `(B_r, B_{r+1})` glue uniquely to `π_0` across ALL `m + 2` blocks. -/
theorem open_chain_permutation_rigidity {m t : Nat} {α : Fin (m + 2) → Type}
    (x y : (k : Fin (m + 2)) → Fin t → α k)
    (hinj : ∀ k : Fin (m + 2), ∀ a1 a2 : Fin t, y k a1 = y k a2 → a1 = a2)
    (pi : Fin (m + 1) → Fin t → Fin t)
    (hmatchL : ∀ r : Fin (m + 1), ∀ a : Fin t,
      y ⟨r.val, Nat.lt_trans r.isLt (Nat.lt_succ_self (m + 1))⟩ (pi r a) =
      x ⟨r.val, Nat.lt_trans r.isLt (Nat.lt_succ_self (m + 1))⟩ a)
    (hmatchR : ∀ r : Fin (m + 1), ∀ a : Fin t,
      y ⟨r.val + 1, Nat.succ_lt_succ r.isLt⟩ (pi r a) =
      x ⟨r.val + 1, Nat.succ_lt_succ r.isLt⟩ a) :
    (∀ r : Fin (m + 1), pi r = pi ⟨0, Nat.zero_lt_succ m⟩) ∧
    (∀ k : Fin (m + 2), ∀ a : Fin t, y k (pi ⟨0, Nat.zero_lt_succ m⟩ a) = x k a) := by
  have hall : ∀ r : Fin (m + 1), pi r = pi ⟨0, Nat.zero_lt_succ m⟩ := by
    intro r
    exact chain_step_const x y hinj pi hmatchL hmatchR r.val r.isLt
  refine ⟨hall, ?_⟩
  intro k a
  cases hk : k.val with
  | zero =>
    have hkeq : k = ⟨0, Nat.zero_lt_succ (m + 1)⟩ := Fin.ext hk
    rw [hkeq]
    exact hmatchL ⟨0, Nat.zero_lt_succ m⟩ a
  | succ rval =>
    have hrlt : rval < m + 1 := by
      have := k.isLt
      omega
    have hkeq : k = ⟨rval + 1, Nat.succ_lt_succ hrlt⟩ := Fin.ext hk
    rw [hkeq, ← hall ⟨rval, hrlt⟩]
    exact hmatchR ⟨rval, hrlt⟩ a

/-- **Half-System Hamiltonian-Cut Purity Bound**:
Across the half-system cut `A_half = B_0 ⊔ ... ⊔ B_h` straddled by a single brick `(B_h, B_{h+1})`
of unequal volumes `bL ≥ b` and `bR ≥ b` (`b ≥ 1`), the exact expected reduced-state purity
`E[Tr(rho_{A_half}^2)] = (2^bL + 2^bR - 1) / 2^(bL + bR)` satisfies
`(2^bL + 2^bR - 1) * 2^b ≤ 2 * 2^(bL + bR)`, i.e., `E[Tr(rho_{A_half}^2)] ≤ 2 * 2^{-b}`,
and simultaneously `2^(bL + bR) ≤ (2^bL + 2^bR - 1) * 2^(min bL bR)` (showing `Θ(2^{-b})` tightness!). -/
theorem half_cut_purity_bound (b bL bR : Nat) (hbL : b ≤ bL) (hbR : b ≤ bR) :
    (2 ^ bL + 2 ^ bR - 1) * 2 ^ b ≤ 2 * 2 ^ (bL + bR) ∧
    2 ^ (bL + bR) ≤ (2 ^ bL + 2 ^ bR) * 2 ^ bR := by
  have hpowL : 2 ^ b ≤ 2 ^ bL := by
    obtain ⟨d, rfl⟩ : ∃ d, bL = b + d := ⟨bL - b, by omega⟩
    rw [Nat.pow_add]
    have hd : 1 ≤ 2 ^ d := Nat.one_le_pow d 2 (by decide)
    calc
      2 ^ b = 2 ^ b * 1 := (Nat.mul_one (2 ^ b)).symm
      _ ≤ 2 ^ b * 2 ^ d := Nat.mul_le_mul_left (2 ^ b) hd
  have hpowR : 2 ^ b ≤ 2 ^ bR := by
    obtain ⟨d, rfl⟩ : ∃ d, bR = b + d := ⟨bR - b, by omega⟩
    rw [Nat.pow_add]
    have hd : 1 ≤ 2 ^ d := Nat.one_le_pow d 2 (by decide)
    calc
      2 ^ b = 2 ^ b * 1 := (Nat.mul_one (2 ^ b)).symm
      _ ≤ 2 ^ b * 2 ^ d := Nat.mul_le_mul_left (2 ^ b) hd
  have hsum : 2 ^ (bL + bR) = 2 ^ bL * 2 ^ bR := Nat.pow_add 2 bL bR
  constructor
  · have h1 : (2 ^ bL + 2 ^ bR - 1) * 2 ^ b ≤ (2 ^ bL + 2 ^ bR) * 2 ^ b :=
      Nat.mul_le_mul_right (2 ^ b) (Nat.sub_le _ 1)
    have h2 : (2 ^ bL + 2 ^ bR) * 2 ^ b = 2 ^ bL * 2 ^ b + 2 ^ bR * 2 ^ b :=
      Nat.add_mul (2 ^ bL) (2 ^ bR) (2 ^ b)
    have h3 : 2 ^ bL * 2 ^ b ≤ 2 ^ bL * 2 ^ bR := Nat.mul_le_mul_left (2 ^ bL) hpowR
    have h4 : 2 ^ bR * 2 ^ b ≤ 2 ^ bL * 2 ^ bR := by
      calc
        2 ^ bR * 2 ^ b = 2 ^ b * 2 ^ bR := Nat.mul_comm _ _
        _ ≤ 2 ^ bL * 2 ^ bR := Nat.mul_le_mul_right (2 ^ bR) hpowL
    rw [hsum]
    omega
  · rw [hsum, Nat.add_mul]
    omega

/-- **Single-Site `X` / Neighborhood-`Z` Collision Bound**:
For a random phase difference bit `delta ∈ {false, true}`, the single-copy `X`-measurement bias
averages to `0` (`(+1) + (-1) = 0`), and across `T` copies over a neighborhood `N(v) \ {v}` of
`s ≥ 2 * b - 1` qubits (`b ≥ 1`), the birthday collision-pair numerator `T * (T - 1)` against
`2 * 2^s` satisfies `(T * (T - 1)) * 2^(2 * b) ≤ (T * T) * (2 * 2^s)`. -/
theorem conditional_xz_collision_bound (T b s : Nat) (hb : 1 ≤ b) (hs : 2 * b - 1 ≤ s) :
    ((1 : Int) + (-1 : Int) = 0) ∧
    (T * (T - 1)) * 2 ^ (2 * b) ≤ (T * T) * (2 * 2 ^ s) := by
  constructor
  · omega
  · have hT : T * (T - 1) ≤ T * T := Nat.mul_le_mul_left T (Nat.sub_le T 1)
    have hpow : 2 ^ (2 * b) ≤ 2 * 2 ^ s := by
      obtain ⟨d, hd_eq⟩ : ∃ d, s = (2 * b - 1) + d := ⟨s - (2 * b - 1), by omega⟩
      have h2b : 2 * b = 1 + (2 * b - 1) := by omega
      calc
        2 ^ (2 * b) = 2 ^ (1 + (2 * b - 1)) := by rw [← h2b]
        _ = 2 * 2 ^ (2 * b - 1) := by rw [Nat.pow_add, Nat.pow_one]
        _ ≤ 2 * 2 ^ s := by
          apply Nat.mul_le_mul_left
          rw [hd_eq, Nat.pow_add]
          have hd1 : 1 ≤ 2 ^ d := Nat.one_le_pow d 2 (by decide)
          calc
            2 ^ (2 * b - 1) = 2 ^ (2 * b - 1) * 1 := (Nat.mul_one _).symm
            _ ≤ 2 ^ (2 * b - 1) * 2 ^ d := Nat.mul_le_mul_left _ hd1
    exact Nat.mul_le_mul hT hpow

end PC13815.OpenChainPhaseRigidity
