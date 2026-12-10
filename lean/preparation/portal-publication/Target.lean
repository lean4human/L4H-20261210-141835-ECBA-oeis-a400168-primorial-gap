import Mathlib.NumberTheory.Primorial
import Mathlib.Data.Nat.Factorization.PrimePow
import Mathlib.Data.Nat.Find
import Mathlib.Data.Finset.Lattice.Fold
import Mathlib.Tactic.NormNum.Prime

/-- Product of the first k primes, with the empty product equal to one. -/
noncomputable def oeisA400168P : ℕ → ℕ
  | 0 => 1
  | k + 1 => primorial (Nat.nth Nat.Prime k)

/-- Length of the primorial base representation, including zero. -/
noncomputable def oeisA400168L (m : ℕ) : ℕ := Nat.find (show ∃ k, m < oeisA400168P k from by
  refine ⟨m + 1, ?_⟩
  change m < primorial (Nat.nth Nat.Prime m)
  exact lt_of_lt_of_le (by omega : m < m + 2)
    ((Nat.add_two_le_nth_prime m).trans le_primorial_self))

/-- Arithmetic derivative, using the prime factorization. -/
def oeisA400168D (n : ℕ) : ℕ := n.factorization.sum (fun p e => e * (n / p))

/-- Maximum of the lengths over all prime-power divisor quotients. -/
noncomputable def oeisA400168M (n : ℕ) : ℕ :=
  (n.divisors.filter IsPrimePow).sup (fun d => oeisA400168L (n / d))

/-- Does OEIS A400168 have a term greater than one? -/
def wishpool_target_prop : Prop :=
  ∃ n : ℕ, 1 ≤ n ∧ oeisA400168M n + 1 < oeisA400168L (oeisA400168D n)
