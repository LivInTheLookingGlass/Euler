/-
Copyright (c) 2026 Olivia Appleton. All rights reserved.
Released under GPLv3 license as described in the file LICENSE
Authors: Olivia Appleton
-/

module

meta import Mathlib.Data.Nat.Digits.Defs

import Mathlib.Data.Nat.Digits.Defs
import Mathlib.Tactic

meta import Euler.Lib.Answers

import Euler.Lib.Answers

/-!
Project Euler Problem Template

Part of the challenge for me was to do the problemDef in pure functional code. I didn't want to
"pollute" this with a `do` block. Of course, I still don't know of a more optimal way to solve
this. Some day I'll revisit this when I do.

`by decide +native` is a _little_ bit cheating, but when you see what it replaced, it makes sense.

Update 1:

Thanks to the magic of Mathlib's Nat.digits, I was able to eliminate the last `decide +native`

Problem:

A palindromic number reads the same both ways. The largest palindrome made from
the product of two 2-digit numbers is 9009 = 91 × 99.

Find the largest palindrome made from the product of two 3-digit numbers.
-/

private def isPalindrome (x : Nat) : Bool :=
  let digits := Nat.digits 10 x
  digits = digits.reverse


/--
The simplest framing of the problem definition
-/
public def problemDef : Nat :=
  let three_digits := (100...1000).toList
  let combos := three_digits.product three_digits
  let products := combos.map (fun x => x.1 * x.2)
  let palindromes := products.filter isPalindrome
  palindromes.max (by
    -- This is going to be a proof by example
    let p := 111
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
    have hpp_pal : isPalindrome pp := by
      simp_all only [List.pair_mem_product, List.mem_map, Prod.exists, p, combos, products, pp]
      obtain ⟨w, h⟩ := hpp
      obtain ⟨w_1, h⟩ := h
      obtain ⟨left, right⟩ := h
      obtain ⟨left, right_1⟩ := left
      rfl
    -- ^ I probably need to rewrite rev_string to make this work
    have hpp_in_pal : pp ∈ palindromes := by
      refine List.mem_filter.mpr ?_
      constructor
      · exact hpp
      · exact hpp_pal
    exact List.ne_nil_of_mem hpp_in_pal
  )


/--
The faster solution to the problem
Other than using a `do` block, I don't think I can evaluate this much faster
-/
public def fast : Int :=
  problemDef


#eval! check 4 fast


theorem agrees_for_input : problemDef = fast := by
  rfl
