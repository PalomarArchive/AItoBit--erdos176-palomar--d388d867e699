# Erdős Problem 176: two finite forcing bounds

Exact extraction from [Formal Conjectures PR #6758](https://github.com/AItoBit/formal-conjectures/blob/2b1ef07d9933c5fb345194f1d5d9653481a740b9/FormalConjectures/ErdosProblems/176.lean). The original work is credited to AItoBit, discloses AI assistance, and retains its Formal Conjectures Authors Apache-2.0 notice. No priority claim is made.

- `Erdos176.apProp_two`: length 50 k³ forces discrepancy ≥ 2 for k ≥ 2.
- `Erdos176.apProp_sqrt`: length 4 ⌈2/(1−c²)⌉² k³ forces discrepancy ≥ c√k for 0 ≤ c < 1 and k ≥ 1.

These are actual finite forcing statements; they do not depend on a convention for infima when no interval works. They do not prove the endpoint c=1, the proportional-threshold question, or [#4693's exact computational values](https://github.com/google-deepmind/formal-conjectures/pull/4693). Earlier related work by Kenta Kitamura proves different quantitative bounds ([threshold two](https://github.com/KitaKen1/erdos176-nk2-polynomial-bound-lean/blob/88be9174c1b85548fa48d2498ba907a9e80f04c7/erdos176_lean4web.lean#L1646-L1651), [square-root threshold](https://github.com/KitaKen1/erdos176-nksqrtk-polynomial-bound-lean/blob/19b2ad31c81207613f7cfdaa68467d3dca98b3b7/Erdos176Lean/Sqrt.lean#L968-L974)).

```sh
lake exe cache get Mathlib.Algebra.Order.Floor.Ring Mathlib.Analysis.Real.Sqrt Mathlib.Algebra.BigOperators.Intervals Mathlib.Algebra.Order.BigOperators.Group.Finset Mathlib.Algebra.Order.Interval.Finset.Basic Mathlib.Data.Int.Interval Mathlib.Tactic
lake build Challenge Solution
lake env lean Audit.lean
lake comparator
```

The Challenge has exactly two intentional statement holes; Solution includes none. The statements and proof bodies match the pinned source, except eight substitutions of deprecated `ite_cond_eq_true` and `ite_cond_eq_false` names with their current equivalents. Both modules compiled locally with the pinned Lean 4.35.0-rc2 and Mathlib revision. Solution compiled with warnings treated as errors. The audit reported only `propext`, `Classical.choice`, and `Quot.sound` for both theorems. No independent human proof review or Palomar registration is claimed. The official preflight is still required before intake.
