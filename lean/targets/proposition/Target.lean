import Mathlib

def wishpool_target_prop : Prop :=
  ∀ (p : ℕ) [Fact p.Prime], 3 ≤ p →
    ∀ g : GaloisField p 4, IsPrimitiveRoot g (p ^ 4 - 1) →
      let zeroIndex : Fin (p + 1) := ⟨0, Nat.zero_lt_succ p⟩
      let cyclotomicClass (j : Fin (p + 1)) : Set (GaloisField p 4) :=
        {x | ∃ m : ℕ, x = g ^ (j.val + (p + 1) * m)}
      let graph (I : Finset (Fin (p + 1))) : SimpleGraph (GaloisField p 4) :=
        SimpleGraph.fromRel (fun x y => y - x ∈ (⋃ j ∈ I, cyclotomicClass j))
      let hasCliqueNumber (G : SimpleGraph (GaloisField p 4)) (n : ℕ) : Prop :=
        (∃ S : Finset (GaloisField p 4), G.IsClique (S : Set (GaloisField p 4)) ∧ S.card = n) ∧
          (∀ S : Finset (GaloisField p 4), G.IsClique (S : Set (GaloisField p 4)) → S.card ≤ n)
      Nat.card {I : Finset (Fin (p + 1)) //
        zeroIndex ∈ I ∧ I.card = (p + 1) / 2 ∧ hasCliqueNumber (graph I) (p ^ 2)} =
          (p ^ 2 + 3) / 4
