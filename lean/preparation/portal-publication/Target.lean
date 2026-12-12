import Mathlib

open scoped Classical

universe u

/-- The nonzero zero divisors of a commutative ring. -/
abbrev RatherZeroDivisorUnimodality.Vertex (R : Type u) [CommRing R] :=
  {x : R // x ≠ 0 ∧ ∃ y : R, y ≠ 0 ∧ x * y = 0}

/-- The Anderson–Livingston graph joins distinct vertices with zero product. -/
def RatherZeroDivisorUnimodality.graph (R : Type u) [CommRing R] :
    SimpleGraph (RatherZeroDivisorUnimodality.Vertex R) where
  Adj x y := x ≠ y ∧ x.val * y.val = 0
  symm := ⟨by
    rintro x y ⟨hne, hmul⟩
    exact ⟨hne.symm, by simpa [mul_comm] using hmul⟩⟩
  loopless := ⟨by
    intro x h
    exact h.1 rfl⟩

/-- The coefficient at index k counts all independent vertex sets of size k. -/
noncomputable def RatherZeroDivisorUnimodality.coefficient {V : Type u}
    [Fintype V] (G : SimpleGraph V) (k : ℕ) : ℕ :=
  ((Finset.univ : Finset V).powerset.filter
    (fun (S : Finset V) => G.IsIndepSet (S : Set V) ∧ S.card = k)).card

/-- Rather's unnumbered question on p. 18, expressed as the proposed assertion. -/
def wishpool_target_prop : Prop :=
  ∀ (R : Type u) [CommRing R] [Nontrivial R]
    [Finite (RatherZeroDivisorUnimodality.Vertex R)],
    letI : Fintype (RatherZeroDivisorUnimodality.Vertex R) :=
      Fintype.ofFinite (RatherZeroDivisorUnimodality.Vertex R)
    let G := RatherZeroDivisorUnimodality.graph R
    let a := RatherZeroDivisorUnimodality.coefficient G
    let d := G.indepNum
    ∃ m : ℕ, m ≤ d ∧ MonotoneOn a (Set.Iic m) ∧ AntitoneOn a (Set.Icc m d)
