/-
Copyright 2026 The Formal Conjectures Authors.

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

public import Mathlib.Algebra.Order.Floor.Ring
public import Mathlib.Analysis.Real.Sqrt

/-!
# Erdős Problem 176: two finite forcing bounds

Extracted from Formal Conjectures PR #6758, Apache-2.0:
https://github.com/AItoBit/formal-conjectures/blob/2b1ef07d9933c5fb345194f1d5d9653481a740b9/FormalConjectures/ErdosProblems/176.lean
The original PR reports AI assistance. This package records only the direct
forcing bounds, not the open questions or the source's infimum convention.
-/

@[expose] public section

open scoped BigOperators

namespace Erdos176

/-- `APProp k ℓ N`: every `±1`-colouring `f` of `{1, …, N}` admits a `k`-term arithmetic
progression `a, a + d, …, a + (k-1) d` (with `d ≥ 1`) inside `{1, …, N}` whose signed sum
has absolute value at least `ℓ`. -/
def APProp (k : ℕ) (ℓ : ℝ) (N : ℕ) : Prop :=
  ∀ f : ℕ → ℤ, (∀ n, 1 ≤ n → n ≤ N → f n = 1 ∨ f n = -1) →
    ∃ a d : ℕ, 0 < d ∧ 1 ≤ a ∧ a + (k - 1) * d ≤ N ∧
      ℓ ≤ |((∑ i ∈ Finset.range k, f (a + i * d) : ℤ) : ℝ)|

/-- For $k \ge 2$, every $\pm 1$-colouring of $\{1, \dots, 50 k^3\}$ has a $k$-term arithmetic
progression with signed sum of absolute value at least $2$. -/
theorem apProp_two (k : ℕ) (hk : 2 ≤ k) : APProp k 2 (50 * k ^ 3) := by
  sorry

/-- For $0 \le c < 1$ and $k \ge 1$, with $m = \lceil 2 / (1 - c^2) \rceil$, every
$\pm 1$-colouring of $\{1, \dots, 4 m^2 k^3\}$ has a $k$-term arithmetic progression with signed
sum of absolute value at least $c \sqrt{k}$. -/
theorem apProp_sqrt (c : ℝ) (hc0 : 0 ≤ c) (hc1 : c < 1) (k : ℕ) (hk : 1 ≤ k) :
    APProp k (c * √(k:ℝ)) (4 * ⌈2 / (1 - c ^ 2)⌉₊ ^ 2 * k ^ 3) := by
  sorry

end Erdos176
