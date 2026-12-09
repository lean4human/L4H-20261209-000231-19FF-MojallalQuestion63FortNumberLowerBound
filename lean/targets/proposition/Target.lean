import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Combinatorics.SimpleGraph.Basic
import Mathlib.Algebra.Order.Archimedean.Real.Basic
import Mathlib.Order.Lattice.Nat

open scoped BigOperators

/-- A fort is nonempty and no vertex outside it has exactly one neighbor in it. -/
def mojallalQ63IsFort {n : ℕ} (G : SimpleGraph (Fin n))
    (F : Finset (Fin n)) : Prop :=
  F.Nonempty ∧ ∀ v ∉ F, ¬ ∃! u, u ∈ F ∧ G.Adj v u

/-- The maximum number of pairwise disjoint forts. -/
noncomputable def mojallalQ63FortNumber {n : ℕ} (G : SimpleGraph (Fin n)) : ℕ :=
  sSup {k : ℕ | ∃ F : Fin k → Finset (Fin n),
    (∀ i, mojallalQ63IsFort G (F i)) ∧ Pairwise (fun i j => Disjoint (F i) (F j))}

/-- The minimum size of a zero forcing set, using the fort transversal characterization. -/
noncomputable def mojallalQ63ZeroForcing {n : ℕ} (G : SimpleGraph (Fin n)) : ℕ :=
  sInf {k : ℕ | ∃ B : Finset (Fin n), B.card = k ∧
    ∀ F : Finset (Fin n), mojallalQ63IsFort G F → (B ∩ F).Nonempty}

/-- The optimal value of the fractional fort cover in equation (2.1). -/
noncomputable def mojallalQ63FractionalZeroForcing {n : ℕ}
    (G : SimpleGraph (Fin n)) : ℝ :=
  sInf {cost : ℝ | ∃ w : Fin n → ℝ,
    (∀ v, 0 ≤ w v) ∧
    (∀ F : Finset (Fin n), mojallalQ63IsFort G F → 1 ≤ ∑ v ∈ F, w v) ∧
    cost = ∑ v, w v}

/-- Mojallal's Question 6.3, with the inequality multiplied by two. -/
def wishpool_target_prop : Prop :=
  ∀ (n : ℕ) (G : SimpleGraph (Fin n)),
    mojallalQ63FractionalZeroForcing G = (mojallalQ63ZeroForcing G : ℝ) →
    mojallalQ63ZeroForcing G ≤ 2 * mojallalQ63FortNumber G
