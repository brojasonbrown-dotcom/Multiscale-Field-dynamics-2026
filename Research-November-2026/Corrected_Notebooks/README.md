# Corrected OPF / RHUFT Notebooks

Full, self-contained, rigorous rewrite of the nine OPF Prediction Tests.
Every notebook uses one fixed convention, carries no dropped terms, and — where a
computation is claimed — verifies it **symbolically with the Wolfram Engine so the check
itself returns `True`**. No numerics, no speculation, no false prints.

## Fixed conventions (all notebooks)

- Coordinates $x^\mu=(ct,\mathbf x)$; $\partial_0=\tfrac1c\partial_t$;
  flat metric $\eta_{\mu\nu}=\mathrm{diag}(1,-1,-1,-1)$.
- D'Alembertian $\Box=\eta^{\mu\nu}\partial_\mu\partial_\nu=\tfrac1{c^2}\partial_t^2-\nabla^2$.
- Scalar kinetic term $\tfrac12\eta^{\mu\nu}\partial_\mu\phi\partial_\nu\phi=\tfrac1{2c^2}\dot\phi^2-\tfrac12|\nabla\phi|^2$.
- Stress-energy $T_{\mu\nu}=\sum_i\alpha_i\,\partial_\mu\phi_i\,\partial_\nu\phi_i-\eta_{\mu\nu}\mathcal L$;
  hence energy density $T_{00}=\sum_i\tfrac{\alpha_i}{2c^2}\dot\phi_i^2+\sum_i\tfrac{\alpha_i}{2}|\nabla\phi_i|^2+V$.
- Newtonian weak field $\nabla^2\Phi=\tfrac{4\pi G}{c^2}T_{00}$.
- Equation of state $w=p/\rho$ with $\rho=K+V$, $p=K-V$, $K=\sum_i\tfrac{\alpha_i}{2c^2}\dot\phi_i^2$.

## Corrections applied across the series (was real, now fixed)

1. **Dropped couplings.** In Tests 8/9 the coupling terms `-g1 ρ ν - …` were written on
   lines *without* a trailing continuation operator, so Mathematica silently discarded
   them (making the model spuriously decoupled). Fixed: the operator is now at the end of
   every continued line.
2. **Explicit convention.** The stress-energy/weak-field/EOS $c$-factors are unambiguous
   under the convention above.
3. **Positive-definiteness.** Stability is asserted only through the Hessian
   eigenvalues / principal minors, never by fiat.
4. **Verification discipline.** Every "verified" claim is an actual symbolic check
   returning `True`; no placeholder text is printed as if it were a result.

## Verification record (Wolfram Engine, symbolic)

| Claim | Result |
|---|---|
| Euler–Lagrange $\alpha_i\Box\phi_i+\partial V/\partial\phi_i=0$ | `True` |
| Dispersion $\det K_5(q)=(m_0^2-\alpha_0 q)(m_0^2-g-\alpha_0 q)P_3(q)$ | `True` |
| Noether conservation $\partial_\mu T^{\mu\nu}=\sum_i(\alpha_i\Box\phi_i+\partial V/\partial\phi_i)\partial^\nu\phi_i$ | `True` (diffs `{0,0,0,0}`) |
| $T_{00}=$ Hamiltonian density | `True` |
| Persistence-optimal $\psi_*=\rho-\nu+a$ | `True` |
| Most-stable-potential positive-definiteness | exact |

## Epistemic key (used throughout)

- `[E]` established · `[A]` active conjecture · `[S]` speculative · `[N]` retracted/non-physical · `[OPEN]` not yet done.

## Files

- `NB01_vacuum_dispersion.wl` — reduced 3-field sector; vacuum; dispersion; instability.
- `NB02_energy_linear_stability.wl` — Hamiltonian; Hessian; stability diagnosis.
- `NB03_stress_energy_sign.wl` — stress-energy; sign convention; conservation; positivity.
- `NB04_positive_definite_vacuum.wl` — PD vacuum design; stable dispersion.
- `NB05_dimension_scale_running.wl` — dimensional analysis; scale-dependent coupling.
- `NB05B_stabilized_vacuum.wl` — stabilized vacuum; kink; domain wall.
- `NB06_five_field_persistence.wl` — five-field model; persistence; readout.
- `NB07_covariant_extension.wl` — fixed-background covariant coupling.
- `NB08_backreaction_weak_field.wl` — stress-energy source; weak-field Poisson.
- `NB09_cosmology_FLRW.wl` — FLRW reduction; equation of state.
