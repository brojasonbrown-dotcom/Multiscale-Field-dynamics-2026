#!/usr/bin/env python3
"""13 — Proton tunnelling in the double-well H-bond potential (numerical).

Solves  -hbar^2/(2m) d^2 psi/dx^2 + V(x) psi = E psi  for the oppositional double well
    V(x) = -mu^2/2 x^2 + lambda/4 x^4
and shows that the two lowest levels are split by an exponentially small tunnelling
energy  Delta = E1 - E0  that shrinks as the barrier (the "instability") grows.
"""
import numpy as np
from scipy.linalg import eigh_tridiagonal


def splitting(mu2, lam, L=12.0, N=4000):
    x = np.linspace(-L, L, N)
    dx = x[1] - x[0]
    V = -0.5 * mu2 * x**2 + 0.25 * lam * x**4
    # hbar^2/(2m) = 1  ->  kinetic tridiagonal: diag = 2/dx^2, off = -1/dx^2
    diag = 2.0 / dx**2 + V
    off = -1.0 / dx**2 * np.ones(N - 1)
    w = eigh_tridiagonal(diag, off, select='i', select_range=(0, 1), eigvals_only=True)
    return w[0], w[1]


print("=== Double-well H-bond potential  V(x) = -mu^2/2 x^2 + lambda/4 x^4 ===")
print("=== two lowest eigenstates -> tunnelling splitting  Delta = E1 - E0 ===\n")
print(f"{'mu^2':>6} {'lambda':>8} {'barrier V0':>11} {'E0':>13} {'Delta':>12} {'tunnelling time ~1/Delta':>24}")
for mu2, lam in [(8.0, 1.0), (8.0, 1.5), (8.0, 2.0), (12.0, 1.0), (16.0, 1.0), (24.0, 1.0)]:
    E0, E1 = splitting(mu2, lam)
    V0 = mu2**2 / (4.0 * lam)          # barrier height = mu^4/(4 lam)
    Delta = E1 - E0
    print(f"{mu2:>6.1f} {lam:>8.2f} {V0:>11.2f} {E0:>13.4f} {Delta:>12.3e} {1.0/Delta:>24.2e}")

print("\n=> Delta is exponentially small, and falls as the barrier (instability) grows:")
print("   this is the rigorous signature of proton tunnelling through the 'nothing' at x=0.")
