/-
Copyright 2025 The Formal Conjectures Authors.
Modifications Copyright 2026 Eonwoo Yoo.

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
module

public import Mathlib.Algebra.Field.Defs
public import Mathlib.Algebra.Module.Pi
public import Mathlib.Data.Fintype.Card
public import Mathlib.Data.Rat.Defs

@[expose] public section

namespace Kakeya

/--
A finite field variant of the Kakeya problem considers subsets of `𝔽_qⁿ` that contain a line in
every direction.
-/
def IsKakeyaFinite {F : Type*} [Field F] [Fintype F] {n : ℕ} (S : Finset (Fin n → F)) : Prop :=
  ∀ v, v ≠ 0 → ∃ a, ∀ t : F, a + t • v ∈ S

end Kakeya
