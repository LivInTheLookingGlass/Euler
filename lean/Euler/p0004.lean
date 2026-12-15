/-
Copyright (c) 2026 Olivia Appleton. All rights reserved.
Released under GPLv3 license as described in the file LICENSE
Authors: Olivia Appleton
-/

module

-- import Batteries.Data.List.Basic

import Mathlib.Tactic

import Euler.Lib.Answers

/-!
Project Euler Problem Template

Part of the challenge for me was to do the problem_def in pure functional code. I didn't want to
"pollute" this with a `do` block. Of course, I still don't know of a more optimal way to solve
this. Some day I'll revisit this when I do.

`by decide +native` is a _little_ bit cheating, but when you see what it replaced, it makes sense.

Problem:

A palindromic number reads the same both ways. The largest palindrome made from
the product of two 2-digit numbers is 9009 = 91 × 99.

Find the largest palindrome made from the product of two 3-digit numbers.
-/

private def rev_string (x : String) : String :=
  String.ofList x.toSlice.revChars.toList


private def is_palindrome (x : Int) : Bool :=
  x.repr = rev_string x.repr


public def problem_def : Int :=
  -- The simplest framing of the problem definition
  let three_digits := (100...1000).toList
  let combos := three_digits.product three_digits
  let products := combos.map (fun x => x.1 * x.2)
  let palindromes := products.filter is_palindrome
  palindromes.max (by decide +native)
  /-
  palindromes.max (by
    -- This is going to be a proof by example
    let p : Int := 111
    let pp := p * p
    have hp_bounds : p ≥ 100 ∧ p < 1000 := by omega
    have hp : p ∈ three_digits := by exact Std.Rco.mem_toList_iff_mem.mpr hp_bounds
    have hpp_c : (p, p) ∈ combos := by
      simp_all only [and_self, List.pair_mem_product, p, three_digits, combos]
    have hpp : pp ∈ products := by refine List.mem_map.mpr (
      by
        let a := (p, p)
        refine ⟨a, hpp_c, (by dsimp [a])⟩
    )
    have hpp_pal : is_palindrome pp := by decide +native
    -- ^ I probably need to rewrite rev_string to make this work
    have hpp_in_pal : pp ∈ palindromes := by
      refine List.mem_filter.mpr ?_
      constructor
      · exact hpp
      · exact hpp_pal
    exact List.ne_nil_of_mem hpp_in_pal
  ) -/


public def fast : Int :=
  -- The faster solution to the problem
  -- Other than using a `do` block, I don't think I can evaluate this much faster
  problem_def


#eval check 4 fast


theorem agrees_for_input : problem_def = fast := by
  rfl
