Lean Section
===============

.. |Fri| image:: https://img.shields.io/github/actions/workflow/status/LivInTheLookingGlass/Euler/lean.yml?logo=github&label=Ln%20Tests
   :target: https://github.com/LivInTheLookingGlass/Euler/actions/workflows/lean.yml

|Fri|

All problems are solved in Lean4.

Organization
------------

All Lean files share a common prefix with their problem number. All shared
functions are moved to header files in the include subfolder

Makefile
--------

There are three main recipes in this Makefile

test
~~~~

This recipe runs tests in a single thread and performs benchmarks on each.

test\_\*
~~~~~~~~

This recipe currently redirects to ``test``, but in future versions may
spawn a number of threads equal to the suffix given, with ``auto`` equalling
the number of CPUs on the system.

clean
~~~~~

This removes any build files.

lint
~~~~

This recipe indicates any stylistic errors that have crept in.

Tests
-----

Generic Problems
~~~~~~~~~~~~~~~~

For each problem it will check the answer against a known dictionary. If
the problem is not in the "known slow" category (meaning that I generate
the correct answer with a poor solution), it will run it as many times
as the benchmark plugin wants. Otherwise it is run exactly once.

A test fails if it gets the wrong answer or if it takes more than 1
minute.

Dependencies
------------

I try to keep the dependencies of this project as small as possible.
At the moment the only dependency is Mathlib.

Problems Solved
---------------

-  ☒ `1 <./Euler/p0001.lean>`__
-  ☒ `2 <./Euler/p0002.lean>`__
-  ☒ `2 <./Euler/p0003.lean>`__
-  ☒ `4 <./Euler/p0004.lean>`__
-  ☒ `5 <./Euler/p0005.lean>`__ (lacks proof)
-  ☒ `6 <./Euler/p0006.lean>`__
-  ☒ `7 <./Euler/p0007.lean>`__
-  ☒ `10 <./Euler/p0010.lean>`__
-  ☒ `11 <./Euler/p0011.lean>`__
-  ☒ `13 <./Euler/p0013.lean>`__
-  ☒ `16 <./Euler/p0016.lean>`__
-  ☒ `17 <./Euler/p0017.lean>`__
-  ☒ `20 <./Euler/p0020.lean>`__
-  ☒ `29 <./Euler/p0029.lean>`__
-  ☒ `36 <./Euler/p0036.lean>`__
-  ☒ `48 <./Euler/p0048.lean>`__
-  ☒ `836 <./Euler/p0836.lean>`__
