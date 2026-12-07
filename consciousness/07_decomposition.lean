-- 07_decomposition.lean — Lean 4 toolchain check + formalization targets
-- Compile: lean 07_decomposition.lean
-- Status: demonstrates the toolchain compiles; the framework's Theorems 1–6
-- (Parts 1–6) are the formalization target and require mathlib.

-- Trivial proof to confirm the toolchain is live:
theorem two_plus_two_is_four : 2 + 2 = 4 := by
  rfl

-- FORMALIZATION TARGETS (require Mathlib; stated here as the program of work):
--  Theorem 1 (density decomposition):  for a finite vector ψ and projection P_k,
--      ‖ψ‖² = ‖P_k ψ‖² + ‖(I - P_k) ψ‖²   (Pythagoras in a Hilbert space)
--  Theorem 2 (gap = unmeasured density):  gap_k² = ρ - ρ_k
--  Theorem 3 (monotone accumulation):     ρ_k ↑ ρ
--  Theorem 4 (density is the unique measurement functional)
--  Theorem 5 (density is the rotation-invariant scalar)
--  Theorem 6 (Gleason's theorem — already formalized in Mathlib as part of
--             quantum-measurement theory; cited, not re-derived)
