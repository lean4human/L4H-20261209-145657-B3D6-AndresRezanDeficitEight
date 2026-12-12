-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.Combinatorics.Graph.MatchedInvolution.DeficitEight.EightDeficit

open SimpleGraph

private theorem admitsStrictlyMatched_iff {n : ℕ} (G : SimpleGraph (Fin n)) :
    AndresRezanDeficitEight.AdmitsStrictlyMatched G ↔
      ∃ σ : G ≃g G, AndresRezan.StrictlyMatched σ := by
  unfold AndresRezanDeficitEight.AdmitsStrictlyMatched AndresRezan.StrictlyMatched
  constructor
  · rintro ⟨σ, hinv, hmoved, hclique⟩
    refine ⟨σ, hinv, hmoved, ?_⟩
    intro v w hne hv hw
    exact hclique hv hw hne
  · rintro ⟨σ, hinv, hmoved, hfixed⟩
    refine ⟨σ, hinv, hmoved, ?_⟩
    intro v hv w hw hne
    exact hfixed hne hv hw

theorem wishpool_solution : wishpool_target_prop := by
  intro n hd
  let m := n.choose 2 - 8
  have quotientEquiv :
      Quotient (AndresRezanDeficitEight.isoSetoid n m) ≃
        Quotient (AndresRezan.originalIsoSetoid n m) := by
    refine
      { toFun := Quotient.lift
          (fun G => Quotient.mk _ ⟨G.val, G.property.1,
            (admitsStrictlyMatched_iff G.val).mp G.property.2⟩) ?_
        invFun := Quotient.lift
          (fun G => Quotient.mk _ ⟨G.val, G.property.1,
            (admitsStrictlyMatched_iff G.val).mpr G.property.2⟩) ?_
        left_inv := ?_
        right_inv := ?_ }
    · intro G H h
      exact Quotient.sound h
    · intro G H h
      exact Quotient.sound h
    · intro q
      refine Quotient.inductionOn q ?_
      intro G
      rfl
    · intro q
      refine Quotient.inductionOn q ?_
      intro G
      rfl
  exact (Nat.card_congr quotientEquiv).trans
    (AndresRezan.ConnectedCensus.paper_deficit_eight n hd)
