import Mathlib

open SimpleGraph

/-- A self-inverse automorphism matches each moved vertex to a neighbor
and has a clique as its fixed-point set. -/
def AndresRezanDeficitEight.AdmitsStrictlyMatched {V : Type} (G : SimpleGraph V) : Prop :=
  ∃ σ : G ≃g G, Function.Involutive σ ∧
    (∀ v, σ v ≠ v → G.Adj v (σ v)) ∧ G.IsClique {v | σ v = v}

/-- Labeled representatives of the graphs counted by the paper. -/
def AndresRezanDeficitEight.Graphs (n m : ℕ) :=
  {G : SimpleGraph (Fin n) // Nat.card G.edgeSet = m ∧
    AndresRezanDeficitEight.AdmitsStrictlyMatched G}

/-- The equivalence relation on representatives is ordinary graph isomorphism. -/
def AndresRezanDeficitEight.isoSetoid (n m : ℕ) :
    Setoid (AndresRezanDeficitEight.Graphs n m) where
  r G H := Nonempty (G.val ≃g H.val)
  iseqv := ⟨fun G => ⟨SimpleGraph.Iso.refl G.val⟩,
    fun ⟨f⟩ => ⟨f.symm⟩, fun ⟨f⟩ ⟨g⟩ => ⟨f.trans g⟩⟩

/-- Andres–Režan, Problem 8.1 with eight edges missing from the complete graph. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 8 ≤ n.choose 2 →
    Nat.card (Quotient (AndresRezanDeficitEight.isoSetoid n (n.choose 2 - 8))) =
      [1, 5, 14, 28, 45, 58, 67, 73, 76, 77, 78, 79][min n 16 - 5]?.getD 0
