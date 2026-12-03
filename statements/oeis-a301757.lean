import Mathlib

/-!
# A301757: Positive determinant values assumed by performing all permutations of entries in the 3 X 3 matrix of A301372.

Source: https://oeis.org/A301757
Credit: @lwcfr

A 3 X 3 matrix with given 9 entries can produce at most A088021(3) = 9!/(3!)^2 = 10080 distinct
determinants when all positional permutations of its entries are performed. A098072 asks for a
3 X 3 matrix with nonnegative entries attaining 10080 distinct determinants whose largest entry is
as small as possible. A301372 gives the entries 0, 1, 20, 54, 61, 87, 89, 97, 99 (largest entry 99),
and A301757 lists the 5040 positive determinants of this "conjectured optimal matrix minimizing its
greatest matrix entry" (H. Pfoertner, 2018).

Conjecture: 99 is the least possible largest entry, i.e. some 3 X 3 matrix with nonnegative integer
entries, all at most 99, attains 10080 distinct determinants under all permutations of its entries,
and no such matrix with all entries at most 98 does.

The entries are a function `v : Fin 3 × Fin 3 → ℕ` (the matrix itself; entries may repeat, since the
source only asks for nonnegative entries), a positional permutation is a permutation `σ` of the 9
positions, and the permuted matrix has entry `v (σ (i, j))` at position `(i, j)`.
-/

namespace OMA.S_oeis_a301757

/-- The set of determinants obtained from the 3 X 3 matrix `v` by all permutations of its 9 entries. -/
def dets (v : Fin 3 × Fin 3 → ℕ) : Finset ℤ :=
  Finset.univ.image fun σ : Equiv.Perm (Fin 3 × Fin 3) =>
    (Matrix.of fun i j => (v (σ (i, j)) : ℤ)).det

/-- 99 is the least `m` such that some 3 X 3 matrix with nonnegative integer entries, all at most `m`,
produces 10080 distinct determinants under all permutations of its entries. -/
theorem main :
    IsLeast {m : ℕ | ∃ v : Fin 3 × Fin 3 → ℕ, (∀ p, v p ≤ m) ∧ (dets v).card = 10080} 99 := by
  sorry

end OMA.S_oeis_a301757
