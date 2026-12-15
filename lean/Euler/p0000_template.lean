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

<Description of the solution process>

Problem:

<Problem Description>
-/

public def problem_def : Int :=
  -- The simplest framing of the problem definition
  -- Add whatever args are needed
  0


public def fast : Int :=
  -- The faster solution to the problem
  -- Match args to problem_def
  0


-- #eval check <id> (fast <args>)


theorem agrees_for_input : problem_def = fast := by
  rfl
