import Mathlib.Analysis.Asymptotics.Defs
import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Data.Finset.Powerset

/-
Adapted from google-deepmind/formal-conjectures, FormalConjectures/ErdosProblems/1087.lean,
commit 9bc65daced6ad17f08f3fada894af359ce75c38b, and the Mathlib-only definitions in
xccElephant/justin-sun-prize-lean, FCPalomar/Erdos1087/Challenge.lean,
commit 57858ecce29f3a3d80ffd25bb0945909c0a46f81.

Copyright 2026 The Formal Conjectures Authors.
Copyright 2026 Chucheng Xiang.

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

    https://www.apache.org/licenses/LICENSE-2.0

Unless required by applicable law or agreed to in writing, software
distributed under the License is distributed on an "AS IS" BASIS,
WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
See the License for the specific language governing permissions and
limitations under the License.
-/

open Filter Asymptotics

abbrev Erdos1087Plane := EuclideanSpace ℝ (Fin 2)

/-- Distances between distinct points, counted once per distance value. -/
noncomputable def erdos1087Distances (S : Finset Erdos1087Plane) : Finset ℝ :=
  S.offDiag.image (fun pair => dist pair.1 pair.2)

/-- The number of four-element subsets in which at least two edge lengths coincide. -/
noncomputable def erdos1087DegenerateCount (P : Finset Erdos1087Plane) : ℕ := by
  classical
  exact ((P.powersetCard 4).filter (fun S => (erdos1087Distances S).card < 6)).card

/-- The maximum degenerate count over planar sets of exactly n distinct points. -/
noncomputable def erdos1087Maximum (n : ℕ) : ℕ :=
  sSup {m : ℕ | ∃ P : Finset Erdos1087Plane, P.card = n ∧ erdos1087DegenerateCount P = m}

/-- Erdős–Purdy's near-cubic bound for repeated-distance four-point sets. -/
def wishpool_target_prop : Prop :=
  ∀ ε : ℝ, 0 < ε →
    (fun n : ℕ => (erdos1087Maximum n : ℝ)) =O[atTop]
      (fun n : ℕ => (n : ℝ) ^ (3 + ε))
