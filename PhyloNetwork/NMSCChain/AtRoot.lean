module

public import Phylogenetics.NMSC.History

/-!
# The forest injected at the root

`Phylogenetics.NMSC.Chain.atRoot N F` puts the forest `F` at the root of `N` and nothing at the
other vertices. It is a valid injection when `F` is a good forest (`validInj_atRoot`). The chain of
`PhyloNetwork.NMSCChain` runs the coalescent down from it; this module holds it alone, so that a
proof that conditions on the lineages at the root loads it without the chain, as Baños 2019
(lean4-banos2019, `Banos2019/Quartet/Conditioning.lean`) does.
-/

@[expose] public noncomputable section

open Phylogenetics Phylogenetics.RootedNetwork Phylogenetics.NMSC Finset
open scoped Classical

namespace Phylogenetics.NMSC.Chain

variable {V E X : Type*} [DecidableEq X] {N : RootedNetwork V E X}

variable (N) in
/-- The forest `F` injected at the root. -/
def atRoot (F : Finset (Finset X)) : V → Finset (Finset X) := fun v => if v = N.root then F else ∅

variable (N) in
omit [DecidableEq X] in
theorem atRoot_root (F : Finset (Finset X)) : atRoot N F N.root = F := ite_eq_left rfl

variable (N) in
omit [DecidableEq X] in
theorem atRoot_of_ne (F : Finset (Finset X)) {v : V} (hv : v ≠ N.root) : atRoot N F v = ∅ :=
  ite_eq_right hv

theorem validInj_atRoot {F : Finset (Finset X)} (hF : IsGoodForest F) : ValidInj (atRoot N F) := by
  refine ⟨fun v => ?_, fun u v huv => disjoint_left.2 fun x hxu hxv => ?_⟩
  · unfold atRoot
    split_ifs
    · exact hF
    · exact isGoodForest_empty
  · by_cases hu : u = N.root
    · have hv : v ≠ N.root := fun h => huv (hu.trans h.symm)
      simp [atRoot, hv] at hxv
    · simp [atRoot, hu] at hxu

end Phylogenetics.NMSC.Chain
