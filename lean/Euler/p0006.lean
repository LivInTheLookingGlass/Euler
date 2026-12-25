/-
Copyright (c) 2026 Olivia Appleton. All rights reserved.
Released under GPLv3 license as described in the file LICENSE
Authors: Olivia Appleton
-/

module

-- import Lean.Meta.Tactic.LibrarySearch

import Mathlib.Tactic

meta import Euler.Lib.Answers

import Euler.Lib.Answers

/-!
Project Euler Problem 6

<Description of the solution process>

Problem:

The sum of the squares of the first ten natural numbers is,
1**2 + 2**2 + ... + 10**2 = 385

The square of the sum of the first ten natural numbers is,
(1 + 2 + ... + 10)**2 = 55**2 = 3025

Hence the difference between the sum of the squares of the first ten natural
numbers and the square of the sum is 3025 − 385 = 2640.

Find the difference between the sum of the squares of the first one hundred
natural numbers and the square of the sum.
-/

private def problemDefPriv1 (x : Nat) : Nat :=
  (1...=x).toArray.sum


private lemma problemDefPriv1_recurr (x : Nat) :
    problemDefPriv1 (x + 1) = problemDefPriv1 x + x + 1 :=
  by
    unfold problemDefPriv1
    conv_lhs => simp only [
      le_add_iff_nonneg_left, zero_le, Nat.toArray_rcc_eq_push, Array.sum_push, ← Nat.add_assoc
    ]
    congr
    exact Eq.symm Nat.toArray_rcc_eq_toArray_rco


private def problemDefPriv2 (x : Nat) : Nat :=
  ((1...=x).toArray.map fun i => i^2).sum


private lemma problemDefPriv2_recurr (x : Nat) :
    problemDefPriv2 (x + 1) = problemDefPriv2 x + (x + 1)^2 :=
  by
    unfold problemDefPriv2
    conv_lhs => simp only [
      le_add_iff_nonneg_left, zero_le, Nat.toArray_rcc_eq_push, Array.map_push, Array.sum_push
    ]
    congr
    exact Eq.symm Nat.toArray_rcc_eq_toArray_rco


/--
The simplest framing of the problem definition
-/
public def problemDef (x : Nat) : Int :=
  -- Add whatever args are needed
  (problemDefPriv1 x)^2 - problemDefPriv2 x


private def fastPriv (x : Nat) : Nat × Nat :=
  if x = 0 then
    (0, 0)
  else
    let prev := fastPriv (x - 1)
    (prev.1 + x, prev.2 + x * x)


private lemma fastPriv_recurr (x : Nat) : fastPriv (x + 1) = fastPriv x + (x + 1, (x + 1)^2) :=
  by induction x with
  | zero => simp_all [fastPriv]
  | succ x ih =>
    unfold fastPriv
    simp only [
      Nat.add_eq_zero_iff, one_ne_zero, and_false, and_self, ↓reduceIte,
      add_tsub_cancel_right, Prod.mk_add_mk, Prod.mk.injEq, Nat.add_right_cancel_iff
    ]
    constructor <;>  -- apply to both branches
    · conv_lhs => unfold fastPriv
      simp [Nat.pow_two]

/--
The faster solution to the problem
-/
public def fast (x : Nat) : Int :=
  -- Match args to problemDef
  let (sum, squares) := fastPriv x
  sum^2 - squares


#eval check 6 (fast 100)


public theorem agrees_for_all (x : Nat) : problemDef x = fast x := by
  induction x with
  | zero => simp_all [problemDef, problemDefPriv1, problemDefPriv2, fast, fastPriv]
  | succ x ih =>
    unfold problemDef fast
    have h1 (a : Nat) : problemDefPriv1 a = (fastPriv a).1 :=
      by induction a with
      | zero => simp [problemDefPriv1, fastPriv]
      | succ a ih => simpa [problemDefPriv1_recurr, fastPriv_recurr, ← Nat.add_assoc]
    have h2 (a : Nat) : problemDefPriv2 a = (fastPriv a).2 :=
      by induction a with
      | zero => simp [problemDefPriv2, fastPriv]
      | succ a ih => simpa [problemDefPriv2_recurr, fastPriv_recurr]
    simp_all


public theorem agrees_for_input : problemDef 100 = fast 100 :=
  by exact agrees_for_all 100
