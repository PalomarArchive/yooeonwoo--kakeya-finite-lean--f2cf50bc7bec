/-
Copyright 2026 Eonwoo Yoo.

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

public import KakeyaFinite.Defs
public import KakeyaFinite.Proof

@[expose] public section

namespace Kakeya

open Fintype in
/--
The finite field Kakeya conjecture asserts that any Kakeya set in `𝔽_qⁿ` has size at
least `c_n · qⁿ` for some constant `c_n` depending only on `n`.
This was first proved by Dvir [Dv08]. The best known bound to date, due to Bukh and Chao [BuCh21],
establishes that any Kakeya set in `𝔽_qⁿ` has size at least `qⁿ / (2 - 1/q)^(n - 1)`.
-/
theorem kakeya_finite {F : Type*} [Field F] [Fintype F] {n : ℕ} (hn : 0 < n)
    (K : Finset (Fin n → F)) (hK : IsKakeyaFinite K) :
    card F ^ n / (2 - 1 / card F : ℚ) ^ (n - 1) ≤ K.card := by
  obtain ⟨d, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hn.ne'
  cases d with
  | zero =>
    obtain ⟨a, ha⟩ := hK (fun _ => 1) (by
      intro h; simpa using congrFun h (0 : Fin 1))
    let f (t : F) : K := ⟨_, ha t⟩
    have hf : Function.Injective f := by
      intro t s h
      have hh := congrArg (fun z : K => z.val 0) h
      simpa [f] using hh
    have hcard := Fintype.card_le_of_injective f hf
    rw [Fintype.card_coe] at hcard
    simpa using (show (Fintype.card F : ℚ) ≤ K.card by exact_mod_cast hcard)
  | succ d =>
    have hq : 2 ≤ Fintype.card F := Fintype.one_lt_card
    simpa using KakeyaCount.finish (d := d + 1) (K := K.card) (by omega) hq
      (fun m _ => KakeyaLines.dimension_bound K hK m)

end Kakeya
