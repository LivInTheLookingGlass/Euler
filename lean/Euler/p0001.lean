/-
Copyright (c) 2026 Olivia Appleton. All rights reserved.
Released under GPLv3 license as described in the file LICENSE
Authors: Olivia Appleton
-/

module

import Init.Prelude
import Mathlib.Tactic
import Lean.Meta.Tactic.LibrarySearch

/-!
Project Euler Problem 1

A lot of this is me trying to establish the pattern to use for future Lean
implementations. It helps that this problem is somewhat trivial.

Problem:

If we list all the natural numbers below 10 that are multiples of 3 or 5, we
get 3, 5, 6 and 9. The sum of these multiples is 23.

Find the sum of all the multiples of 3 or 5 below 1000.
-/

public def problem_def (x : Nat) : Int :=
  if x = 0 then
    0
  else if x % 3 = 0 ∨ x % 5 = 0 then
    x + problem_def (x - 1)
  else
    problem_def (x - 1)


private lemma problem_def_recurrence (x : Nat) :
  problem_def (x + 1) = problem_def x + if (x + 1) % 3 = 0 ∨ (x + 1) % 5 = 0 then x + 1 else 0 :=
  by
    conv_lhs =>
      rw [problem_def]
    grind only [#ff50]


private def summation (up_to : Nat) (factor : Nat) : Nat :=
  let n := up_to / factor
  (n + 1) * n * factor / 2


public def fast (x : Nat) : Int :=
  summation x 3 + summation x 5 - summation x 15


private lemma add_div_two {A B : Nat} (hA : 2 ∣ A) :
    A / 2 + B / 2 = (A + B) / 2 := by
  omega


private lemma summation_recurrence (x : Nat) (f : Nat) (hf : f > 1) :
  summation (x + 1) f = (if (x + 1) % f = 0 then x + 1 else 0) + summation x f :=
    by
      unfold summation
      by_cases h1_f : (x + 1) % f = 0
      · have ha : (x + 1) / f = x / f + 1 := by exact Nat.succ_div_of_mod_eq_zero h1_f
        simp_all only [gt_iff_lt, ↓reduceIte]
        rw [Nat.mul_succ]
        have h1 : x + 1 = (x / f + 1) * f := by
          refine (Nat.eq_div_iff_mul_eq_left ?_ ?_).mp (id (Eq.symm ha))
          · omega
          · omega
        conv =>
          rhs
          rw [h1]
        generalize hq : x / f = q
        rw [← Nat.mul_add_one]
        have h2 : (q + 1) * 2 * f / 2 = (q + 1) * f :=
          by
            rw [Nat.mul_comm, ← Nat.mul_assoc, Nat.mul_div_assoc, Nat.div_self]
            · rw [Nat.mul_one, Nat.mul_comm]
            · decide
            · rfl
        rw [← h2]
        have hA : 2 ∣ (q + 1) * 2 * f := by
          refine ⟨(q + 1) * f, ?_⟩
          ring
        rw [add_div_two hA]
        congr
        conv =>
          rhs
          rw [Nat.mul_comm, Nat.add_comm, Nat.mul_comm, ← Nat.mul_add, Nat.mul_comm]
        congr
        conv =>
          rhs
          rw [← Nat.mul_add, Nat.mul_comm]
      · simp_all
        congr 2
        have ha : (x + 1) / f = x / f := by
          have hf0 : 0 < f := by omega
          have hf_0 : x % f < f := Nat.mod_lt x hf0
          have hf_1 : (x + 1) % f < f := Nat.mod_lt (x + 1) hf0
          exact Nat.succ_div_of_mod_ne_zero h1_f
        simp_all


private lemma fast_recurrence (x : Nat) :
  fast (x + 1) = fast x + if (x + 1) % 3 = 0 ∨ (x + 1) % 5 = 0 then x + 1 else 0 :=
    by
      unfold fast
      rw [summation_recurrence x 3 (by decide)]
      rw [summation_recurrence x 5 (by decide)]
      rw [summation_recurrence x 15 (by decide)]
      induction x with
      | zero => simp_all
      | succ x ih =>
        by_cases h1_3 : (x + 1) % 3 = 0
        · by_cases h1_5 : (x + 1) % 5 = 0
          · have h1_15 : (x + 1) % 15 = 0 := by omega
            by_cases h2_3 : (x + 2) % 3 = 0
            · by_cases h2_5 : (x + 2) % 5 = 0
              · omega
              · omega
            · by_cases h2_5 : (x + 2) % 5 = 0
              · omega
              · have h2_15 : (x + 2) % 15 ≠ 0 := by omega
                simp_all
          · have h1_15 : (x + 1) % 15 ≠ 0 := by omega
            by_cases h2_3 : (x + 2) % 3 = 0
            · by_cases h2_5 : (x + 2) % 5 = 0
              · omega
              · have h2_15 : (x + 2) % 15 ≠ 0 := by omega
                omega
            · have h2_15 : (x + 2) % 15 ≠ 0 := by omega
              by_cases h2_5 : (x + 2) % 5 = 0
              · simp_all
                omega
              · simp_all
        · have h1_15 : (x + 1) % 15 ≠ 0 := by omega
          by_cases h1_5 : (x + 1) % 5 = 0
          · by_cases h2_3 : (x + 2) % 3 = 0
            · by_cases h2_5 : (x + 2) % 5 = 0
              · have h1_15 : (x + 2) % 15 = 0 := by omega
                omega
              · simp_all
                omega
            · have h1_15 : (x + 2) % 15 ≠ 0 := by omega
              by_cases h2_5 : (x + 2) % 5 = 0
              · omega
              · simp_all
          · by_cases h2_5 : (x + 2) % 5 = 0
            · simp_all
              omega
            · have h2_15 : (x + 2) % 15 ≠ 0 := by omega
              simp_all
              omega


#guard fast 999 = 233168


theorem agrees_up_to_999 : ∀ x, x ≤ 999 → problem_def x = fast x := by
  intro x
  induction x with
  | zero =>
      rw [problem_def, fast]
      unfold summation
      simp_all
  | succ x ih =>
      intro hbound
      have hx : x ≤ 999 := by omega
      rw [problem_def_recurrence, fast_recurrence]
      rw [ih hx]
