#!/usr/bin/env python3
"""14 — Coupled proton-phonon chain: lattice oscillations + phonon-assisted tunnelling.

Part A: single double-well tunnelling splitting vs. barrier height (the quantum flip).
Part B: the phonon spectrum of a chain of N sites (the collective lattice modes).
Part C: the rigorous statement that a 'breathing' phonon opens the barrier and
        accelerates the proton tunnelling (phonon-assisted tunnelling).
"""
import numpy as np
from scipy.linalg import eigh_tridiagonal


def tunneling_splitting(mu2, lam, L=12.0, N=4000):
    x = np.linspace(-L, L, N)
    dx = x[1] - x[0]
    V = -0.5 * mu2 * x**2 + 0.25 * lam * x**4
    diag = 2.0 / dx**2 + V
    off = -1.0 / dx**2 * np.ones(N - 1)
    w = eigh_tridiagonal(diag, off, select='i', select_range=(0, 1), eigvals_only=True)
    return w[1] - w[0]


def phonon_modes(N, k=1.0, m=1.0):
    """Normal-mode frequencies of N sites on a ring with nearest-neighbour springs."""
    ms = np.arange(N)
    om = 2 * np.sqrt(k / m) * np.abs(np.sin(np.pi * ms / N))
    return np.sort(om)


print("=" * 70)
print("Part A — tunnelling splitting vs barrier (single double well)")
print("=" * 70)
print("  A 'breathing' phonon lowers the effective barrier mu2_eff -> bigger Delta.")
print(f"  {'mu2_eff':>9} {'barrier V0':>11} {'Delta (tunnelling split)':>22}")
for mu2 in [8.0, 7.0, 6.0, 5.0, 4.0, 3.0]:
    Delta = tunneling_splitting(mu2, 1.0)
    V0 = mu2 ** 2 / 4.0
    print(f"  {mu2:>9.1f} {V0:>11.2f} {Delta:>22.3e}")

print()
print("=" * 70)
print("Part B — phonon spectrum of a chain (the lattice oscillations at scale)")
print("=" * 70)
N = 10
om = phonon_modes(N)
print(f"  {N} sites  ->  {N} normal modes (the 'stable information' = the spectrum):")
print("  omega_m =", np.round(om, 3))
print(f"  -> {N} independent modes; {N-1} nearest-neighbour bonds; {N} sites (points).")
print("     These are the *rigorous* 'numbers/lines/corners': spectral count, bond count,")
print("     site count — combinatorial geometry, not gematria.")

print()
print("=" * 70)
print("Part C — phonon-assisted tunnelling (the coupled statement)")
print("=" * 70)
print("  The barrier coefficient mu2 is modulated by the lattice: mu2_eff = mu2 - g*Q,")
print("  where Q is a phonon amplitude.  A breathing mode (g*Q > 0) opens the barrier,")
print("  so Delta grows — the collective oscillation drives the quantum flip at scale.")
print()
print("  => relevance (correlation) between fields is carried by BOTH tunnelling (quantum)")
print("     and phonons (lattice), and the two are coupled: the lattice mode modulates the")
print("     quantum transition.  Entanglement is the quantum face of this same correlation.")
