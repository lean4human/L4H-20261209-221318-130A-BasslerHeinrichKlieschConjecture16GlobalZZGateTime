import Mathlib

open scoped BigOperators

/-- Sign encodings with the final sign fixed to +1 (Boolean false). -/
abbrev GlobalZZSignVec (n : ℕ) :=
  {s : Fin n → Bool // ∀ i, i.val + 1 = n → s i = false}

/-- A nonnegative schedule reproduces each strictly upper triangular coupling. -/
def globalZZIsFeasible {n : ℕ} (M : Matrix (Fin n) (Fin n) ℝ) (lam : GlobalZZSignVec n → ℝ) : Prop :=
  (∀ m, 0 ≤ lam m) ∧ ∀ i j, i < j →
    M i j = ∑ m, lam m * ((-1 : ℝ) ^ (m.val i).toNat * (-1 : ℝ) ^ (m.val j).toNat)

/-- The largest absolute coupling, with zero included in the finite maximum. -/
noncomputable def globalZZOffDiagSup {n : ℕ} (M : Matrix (Fin n) (Fin n) ℝ) : ℝ :=
  Finset.univ.sup' Finset.univ_nonempty (fun p : Option (Fin n × Fin n) =>
    p.elim 0 (fun e => if e.1 < e.2 then |M e.1 e.2| else 0))

/-- The parity-dependent factor in the gate-time bound. -/
noncomputable def globalZZGateBound (n : ℕ) : ℝ := ((if Even n then n - 1 else n : ℕ) : ℝ)

/-- Conjecture 16, in the bounded feasible schedule formulation of the upper bound. -/
def wishpool_target_prop : Prop :=
  ∀ (n : ℕ), 2 ≤ n → ∀ M : Matrix (Fin n) (Fin n) ℝ,
    M.IsSymm → (∀ i, M i i = 0) →
    ∃ lam, globalZZIsFeasible M lam ∧ ∑ m, lam m ≤ globalZZGateBound n * globalZZOffDiagSup M
