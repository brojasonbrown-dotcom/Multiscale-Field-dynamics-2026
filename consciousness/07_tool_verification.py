#!/usr/bin/env python3
"""07 — Re-verify the framework with the new tools: symengine (speed) + jax (autodiff)."""
import time

# ---------- 1. symengine vs sympy: symbolic expansion speed ----------
import sympy
import symengine

x, y, z = sympy.symbols("x y z")
sx, sy, sz = symengine.symbols("x y z")

t0 = time.perf_counter()
e_sympy = sympy.expand((x + y + z) ** 15)
t_sympy = time.perf_counter() - t0

t0 = time.perf_counter()
e_se = symengine.expand((sx + sy + sz) ** 15)
t_symengine = time.perf_counter() - t0

print("=== symengine vs sympy (symbolic expand (x+y+z)^15) ===")
print(f"  sympy    : {t_sympy*1000:8.1f} ms   terms={len(e_sympy.as_terms() if hasattr(e_sympy,'as_terms') else str(e_sympy).split('+'))}")
print(f"  symengine: {t_symengine*1000:8.1f} ms   terms={len(str(e_se).split('+'))}")

# a differentiation check (symengine computes it correctly)
from symengine import sin, cos, diff, series
xs = symengine.Symbol("x")
print("  symengine d/dx sin(x)cos(x) =", diff(sin(xs) * cos(xs), xs))
print("  symengine series e^x         =", series(symengine.exp(xs), xs, 0, 5))

# ---------- 2. jax: multiscale cascade + gradient descent (autodiff) ----------
import jax
import jax.numpy as jnp

Rs = 1.3
lam0 = 1.0
mu0 = 1.0

def rho_inf(mu):
    return mu ** 2 / (lam0 * (Rs ** 2 - 1))

print("\n=== jax: geometric density cascade (infinite-mode limit) ===")
mus = [mu0]
for s in range(6):
    mus.append(float(jnp.sqrt(rho_inf(mus[-1]))))
print("  mu_s =", [round(m, 4) for m in mus])

# oppositional potential (single mode) + autodiff gradient descent
def V(psi, mu):
    return -0.5 * mu ** 2 * psi ** 2 + 0.25 * lam0 * psi ** 4

grad_V = jax.grad(V, argnums=0)

print("\n=== jax: autodiff descent to the oppositional balance point ===")
print("  (scale-adapted gain eta = 0.9/(2 mu^2); a fixed eta diverges for mu>1)")
for mu in (1.0, 1.5, 2.0):
    psi = 0.3
    eta = 0.9 / (2 * mu ** 2)
    for _ in range(200):
        psi = psi - eta * grad_V(psi, mu)
    expect = mu / (lam0 ** 0.5)
    print(f"  mu={mu}:  psi* = {float(psi):.6f}   (analytic = {expect:.6f})")

print("\nDONE")
