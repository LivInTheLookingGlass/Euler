/-
Copyright (c) 2026 Olivia Appleton. All rights reserved.
Released under GPLv3 license as described in the file LICENSE
Authors: Olivia Appleton
-/

module

-- import Lean.Meta.Tactic.LibrarySearch

import Mathlib.Tactic

import Euler.Lib.Answers

/-!
Project Euler Problem Template

This is still funny, but also hard to make fit into this template

Problem:

Let A be an **affine plane** over a **radically integral local field** F with residual
characteristic p.

We consider an **open oriented line section** U of A with normalized Haar measure m.

Define f(m,p) as the maximal possible discriminant of the **jacobian** associated to the
**orthogonal kernel embedding** of U into A.

Find f(20230401, 57). Give as your answer the concatenation of the first letters of each bolded word
-/

public def problem_def : String :=
  -- The simplest framing of the problem definition
  let bolded := [
    "affine", "plane", "radically", "integral", "local", "field", "open", "oriented", "line",
    "section", "jacobian", "orthagonal", "kernel", "embedding"
  ]
  String.ofList (bolded.map fun x => String.Pos.Raw.get! x 0)


public def fast : String :=
  -- The faster solution to the problem
  "aprilfoolsjoke"


#eval check 836 fast


theorem agrees_for_input : problem_def = fast := by
  rfl
