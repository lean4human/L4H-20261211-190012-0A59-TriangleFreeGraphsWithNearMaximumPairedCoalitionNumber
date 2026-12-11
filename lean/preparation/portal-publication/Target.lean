import Mathlib

def wishpool_target_prop : Prop :=
  ∀ (n : ℕ) (G : SimpleGraph (Fin n)),
    (∀ u v w, G.Adj u v → G.Adj v w → ¬ G.Adj w u) →
    let pairedDominating : Set (Fin n) → Prop := fun S =>
      (∀ v, v ∈ S ∨ ∃ w ∈ S, G.Adj v w) ∧
      (∃ M : G.Subgraph, M.verts = S ∧ M.IsMatching)
    let pairedCoalitionPartition : Finset (Set (Fin n)) → Prop := fun parts =>
      (∀ A ∈ parts, A.Nonempty) ∧
      (parts : Set (Set (Fin n))).PairwiseDisjoint id ∧
      (∀ v, ∃ A ∈ parts, v ∈ A) ∧
      (∀ A ∈ parts, ¬ pairedDominating A ∧
        ∃ B ∈ parts, B ≠ A ∧ Disjoint A B ∧
          ¬ pairedDominating B ∧ pairedDominating (A ∪ B))
    let pc : ℕ := sSup {k : ℕ |
      ∃ parts : Finset (Set (Fin n)), pairedCoalitionPartition parts ∧ parts.card = k}
    let outside : Fin n → Fin n → Fin n → Fin n → Prop := fun a b c v =>
      v ≠ a ∧ v ≠ b ∧ v ≠ c
    let edgeAndIsolatedVertex : Prop :=
      ∃ a b c : Fin n,
        a ≠ b ∧ a ≠ c ∧ b ≠ c ∧ G.Adj a b ∧ ¬ G.Adj a c ∧ ¬ G.Adj b c ∧
        (∀ v, outside a b c v → G.Adj v c)
    let pathOnThreeVertices : Prop :=
      ∃ a b c : Fin n,
        a ≠ b ∧ a ≠ c ∧ b ≠ c ∧ G.Adj a b ∧ G.Adj b c ∧ ¬ G.Adj a c ∧
        (∀ v, outside a b c v → G.Adj v a ∨ G.Adj v c) ∧
        (∃ v, outside a b c v ∧ (¬ G.Adj v a ∨ ¬ G.Adj v c))
    let bipartiteWithMissingEdges : Prop :=
      ∃ (left : Set (Fin n)) (a₁ a₂ : Fin n),
        let missing : Fin n → Fin n → Prop := fun u v =>
          u ∈ left ∧ v ∉ left ∧ ¬ G.Adj u v
        a₁ ∈ left ∧ a₂ ∈ left ∧ a₁ ≠ a₂ ∧
        (∀ u v, G.Adj u v → (u ∈ left ↔ v ∉ left)) ∧
        (∃ u, u ∈ left ∧ ∀ v, ¬ missing u v) ∧
        (∃ v, v ∉ left ∧ ∀ u, ¬ missing u v) ∧
        (∃ u v, missing u v) ∧
        (∀ u v, missing u v → u = a₁ ∨ u = a₂) ∧
        (∀ v, ¬ (missing a₁ v ∧ missing a₂ v)) ∧
        ((∀ u, u ∈ left → u = a₁ ∨ u = a₂) ∨
          (∃ v w, v ∉ left ∧ w ∉ left ∧ v ≠ w ∧
            (∀ u, ¬ missing u v) ∧ (∀ u, ¬ missing u w)) ∨
          (∃ u v, missing u v ∧ ∀ w, missing u w → w = v))
    (pc + 2 = n) ↔
      (n = 2 ∧ ∀ u v, ¬ G.Adj u v) ∨
      (4 ≤ n ∧ (edgeAndIsolatedVertex ∨ pathOnThreeVertices ∨ bipartiteWithMissingEdges))
