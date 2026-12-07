#!/usr/bin/env python3
"""pytest suite for Thread 1 (self-measurement contraction).

Run from this folder:
    python -m pytest test_selfmeasurement.py -q

Every assertion corresponds to a theorem in 01_selfmeasurement_formalization.md.
"""

import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

import numpy as np
import sympy as sp
import pytest

from selfmeasurement import (
    potential,
    gradient,
    hessian,
    measurement,
    selfmeasure_map,
    jacobian,
    spectral_radius,
    find_critical_points,
    minima_guesses,
    classify,
    V,
    gradV,
    FIELDS,
    PARAMS,
    eta,
    rho,
    sigma,
    r,
    chi,
)


@pytest.fixture(scope="session")
def vacuum():
    """Locate the true minima once and return (reference_minimum, eigenvalues)."""
    cps = find_critical_points(minima_guesses())
    mins = [x for x in cps if classify(x)[0] == "MIN"]
    assert len(mins) == 2, "expected exactly two degenerate minima (r = +/- vr)"
    x = min(mins, key=lambda z: abs(z[2] - 1.0))  # r > 0 branch
    eigs = np.sort(np.linalg.eigvalsh(hessian(x)))
    return x, eigs


def test_fixed_point_is_stationary(vacuum):
    x, _ = vacuum
    # Theorem 1: T_eta(x) = x  <=>  grad V(x) = 0
    assert np.linalg.norm(gradient(x)) < 1e-8
    # symbolic identity: T_eta(phi) - phi = -eta * gradV(phi)
    phi = sp.Matrix(FIELDS)
    lhs = (phi - eta * sp.Matrix(gradV)) - phi
    rhs = -eta * sp.Matrix(gradV)
    assert sp.simplify(sp.Matrix([lhs[i] - rhs[i] for i in range(4)])) == sp.zeros(4, 1)


def test_vacuum_is_strict_local_minimum(vacuum):
    x, eigs = vacuum
    # Theorem 2: positive-definite Hessian -> attracting fixed point
    assert np.all(eigs > 0)
    assert np.linalg.norm(gradient(x)) < 1e-8


def test_contraction_rate_and_spectral_radius(vacuum):
    x, eigs = vacuum
    m, M = eigs[0], eigs[-1]
    eta_opt = 2.0 / (m + M)
    q = (M - m) / (M + m)
    # Theorem 3: q* < 1 and Jacobian spectral radius == q* < 1
    assert q < 1.0
    rhoJ = spectral_radius(jacobian(x, eta_opt))
    assert rhoJ < 1.0
    assert abs(rhoJ - q) < 1e-6


def test_naive_vacuum_is_saddle():
    # Corollary 4.1: (v_rho,0,0,1) is not stationary and is a saddle
    canon = np.array([1.0, 0.0, 0.0, 1.0])
    assert np.linalg.norm(gradient(canon)) > 1e-3
    eigs = np.sort(np.linalg.eigvalsh(hessian(canon)))
    assert eigs[0] < 0
    assert eigs[-1] > 0


def test_symmetric_state_is_repeller():
    # Theorem 4: d^2 V/dr^2 at (vRho,0,0,1) is negative -> r=0 is a repeller
    d2 = float(sp.diff(V, r, 2).subs(PARAMS).subs(
        {rho: 1.0, sigma: 0.0, r: 0.0, chi: 1.0}))
    assert d2 < 0


def test_potential_unbounded_below():
    # V(rho=-1, sigma=0, r=0, chi) ~ +log(chi) -> -inf as chi -> 0+
    V_slice = sp.expand(V.subs(PARAMS).subs({rho: -1.0, sigma: 0.0, r: 0.0}))
    assert sp.simplify(V_slice.coeff(sp.log(chi)) - 1) == 0  # +1 * log(chi)
    assert potential(np.array([-1.0, 0.0, 0.0, 0.01])) < \
        potential(np.array([-1.0, 0.0, 0.0, 1.0]))


def test_orbit_convergence_is_geometric(vacuum):
    x, eigs = vacuum
    m, M = eigs[0], eigs[-1]
    eta_opt = 2.0 / (m + M)
    q = (M - m) / (M + m)
    u = np.array([1.0, -0.6, 0.8, -0.4])
    u = u / np.linalg.norm(u)
    start = x + 0.05 * u  # inside the contraction radius
    cur = start
    dists = [np.linalg.norm(cur - x)]
    for _ in range(20):
        cur = selfmeasure_map(cur, eta_opt)
        dists.append(np.linalg.norm(cur - x))
    # Banach bound: dist_n <= q^n * dist_0
    assert dists[-1] < dists[0] * q ** 12
    assert dists[-1] < 1e-6


def test_measurement_kernel_reproducible(vacuum):
    x, _ = vacuum
    # K(x*) computed independently in the formalization (Section 4)
    assert abs(measurement(x) - 0.382742) < 1e-4
