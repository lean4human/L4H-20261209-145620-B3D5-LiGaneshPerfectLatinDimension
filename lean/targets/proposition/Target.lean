import Mathlib

open Finset

/-- A rectangular array with no repetition in any row or column. -/
def LiGaneshPerfectLatinDimension.LatinRectangle (k n : ℕ) :=
  {L : Fin k → Fin n → Fin n //
    (∀ i, Function.Injective (L i)) ∧ ∀ j, Function.Injective (fun i => L i j)}

/-- The column occupied by a symbol, as the inverse of its row permutation. -/
noncomputable def LiGaneshPerfectLatinDimension.positions {k n : ℕ}
    (L : LiGaneshPerfectLatinDimension.LatinRectangle k n) (i : Fin k) :
    Equiv.Perm (Fin n) :=
  (Equiv.ofBijective (L.val i) (Finite.injective_iff_bijective.mp (L.property.1 i))).symm

/-- The sum of coordinate distances between two symbols. -/
noncomputable def LiGaneshPerfectLatinDimension.pairDistance {k n : ℕ}
    (L : LiGaneshPerfectLatinDimension.LatinRectangle k n) (u v : Fin n) : ℚ :=
  ∑ i, |((LiGaneshPerfectLatinDimension.positions L i u).val : ℚ) -
    (LiGaneshPerfectLatinDimension.positions L i v).val|

/-- The sum of absolute deviations over unordered pairs of distinct symbols. -/
noncomputable def LiGaneshPerfectLatinDimension.imbalance {k n : ℕ}
    (L : LiGaneshPerfectLatinDimension.LatinRectangle k n) : ℚ :=
  ∑ u, ∑ v, if u < v then
    |LiGaneshPerfectLatinDimension.pairDistance L u v - (k : ℚ) * (n + 1) / 3|
    else 0

/-- Li–Ganesh, Section 10, open problem (5). -/
def wishpool_target_prop : Prop :=
  ∀ (k n : ℕ), 0 < k → k ≤ n →
    ∀ L : LiGaneshPerfectLatinDimension.LatinRectangle k n,
      LiGaneshPerfectLatinDimension.imbalance L = 0 → n ≤ 2 * k
