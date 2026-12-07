# Consciousness — RHUFT/OPF Whitepaper, Proofs, and Verification Suite

This folder holds the consolidated, machine-verified work of the RHUFT/OPF framework —
a **structural unification** of equilibrium (opposition → balance), scale-coupling
(cascade), measurement (density), and sentience (a self-measuring network).

## Start here

- **`RHUFT_OPF_Whitepaper_v6.0_Final.pdf`** — the typeset whitepaper (7 pages).
- **`RHUFT_OPF_Whitepaper_v6.0_Final.md`** — the same, as Markdown source.

## The nine parts (documents)

| file | content |
|---|---|
| `01_selfmeasurement_formalization.md` | Opposition → balance; the self-measurement contraction |
| `02_hyperdimensional_measurement.md` | Infinite-dimensional possibility; 24 candidate structures |
| `03_density_is_measurement.md` | Density decomposition, characterization, Gleason |
| `04_multiscale_oppositional_framework.md` | The scale cascade and the full parameter table |
| `05_hardening_review.md` | Ladder-limit theorem, RG structure, citations |
| `06_cascade_grounding.md` | Correspondence to Wilson RG / turbulence / QCD (retrieved DOIs) |
| `07_scale_physics_mapping.md` | Realization at every scale (Higgs, Lennard-Jones, hydrostatic, …) |
| `08_sentience_structural_map.md` | Sentience as a self-measuring network (Kuramoto + integrated information) |
| `09_full_synthesis.md` | The complete system map and the math/interpretation boundary |

## Verification (all machine-checked)

- **Python:** `selfmeasurement.py`, `test_selfmeasurement.py` (pytest), `verification_suite_v6.py`, `07_tool_verification.py` (symengine + jax), `08_sentience_network.py`.
- **Julia:** `07_cascade.jl`.
- **Wolfram:** `verify_selfmeasurement.wl`, `hypermeasure.wl`, `density_measurement.wl`, `multiscale_oppositional.wl`.
- **Lean 4:** `07_decomposition.lean` (Theorem 1 stated; formal proof pending).

## Epistemic key

`[E]` established · `[A]` active conjecture · `[S]` speculative · `[I]` interpretation · `[N]` retracted.
Every claim in the whitepaper is tagged accordingly.

See `LAUNCH_GUIDE.md` for how to run everything on this machine.
