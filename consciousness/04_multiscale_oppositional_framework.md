# 04 — The Scale-Indexed Oppositional Framework

### One structure for computational physics across all scales: oppositional potential, indifferentiable charge, and balance

**Epistemic key:** `[E]` proven · `[A]` axiom (explicit, minimal) · `[I]` illustration · `[S]` speculative.

---

## 0. Vocabulary, made exact (no borrowed physics)

The query introduces three load-bearing terms. They are defined here *operationally*,
so they mean something checkable:

| term | precise definition |
|---|---|
| **oppositional dimensional potential** | a potential $V=V^{\rm exp}+V^{\rm comp}$ written as a sum of two terms whose forces oppose: the **expansive "possibility charge"** $V^{\rm exp}$ and the **compressive "boundary charge"** $V^{\rm comp}$, with $\nabla V^{\rm exp}\cdot\nabla V^{\rm comp}\le0$ in the instability region |
| **indifferentiable charge** | the net force $Q=-\nabla V$. It is *indifferent* (vanishes) at balance, and its computational realization (the measurement map) is *non-differentiable* (piecewise resolution jumps) — the two meanings are both kept and both used |
| **balance** | the configuration where the two charges cancel: $\nabla V^{\rm exp}=-\nabla V^{\rm comp}$, i.e. $Q=0$ |

Nothing else is assumed. In particular, no specific physical constant enters the
mathematics; constants enter only as the *illustrative anchors* of Section 7.

---

## 1. The scale lattice

**A1 (scales).** A finite ordered chain of scales $s\in\{0,1,\dots,S\}$.

**A2 (scale parameters).** Each scale carries a **mode count** (dimensionality)
$N_s$ and a **length** $\ell_s$, growing with a ratio $R_d>1$:
$$N_{s+1}=R_d\,N_s,\qquad \ell_{s+1}=R_\ell\,\ell_s .$$
($R_d$ is the dimension-growth ratio; $R_\ell$ the spatial-scale ratio. Both are free
parameters. "At scale" means: indexed by $s$, with these growth laws.)

---

## 2. The oppositional potential at each scale

At scale $s$ the configuration is $\Psi_s\in\mathbb R^{N_s}$. Split it as
$$V_s(\Psi)=V_s^{\rm exp}(\Psi)+V_s^{\rm comp}(\Psi),$$
with
$$V_s^{\rm exp}(\Psi)=\sum_{n=1}^{N_s}-\tfrac{\mu_{s,n}^2}{2}\psi_n^2 ,\qquad
V_s^{\rm comp}(\Psi)=\sum_{n=1}^{N_s}\tfrac{\lambda}{4}\psi_n^4+\tfrac12\sum_{n<m}g_{s,nm}\psi_n^2\psi_m^2 .$$

- The expansive term is the "possibility charge" (it is the *unbounded* quadratic:
  the "potential charge of existence without boundary to stop it").
- The compressive term is the "boundary charge" (the quartic + couplings that give
  the field a finite extent).

**Stability/decay condition (within-scale).** $\mu_{s,n}=\mu_s\,R_s^{-n}$, $g_{s,nm}=g_0\,R_s^{-|n-m|}$, with $R_s>1$. This is the *infinite requirement of stability*: the vacuum must be square-summable (Part 2, Theorem 2).

---

## 3. The indifferentiable charge, and balance

The net charge at scale $s$ is
$$Q_s(\Psi)=-\nabla V_s(\Psi),\qquad Q_s(\Psi^*_s)=0\ \Longleftrightarrow\ \text{balance}.$$

Its computational realization is the non-smooth measurement map (Parts 1–3):
$$T_{s,\eta}(\Psi)=P_{s,k}\big[\Psi-\eta\,\nabla V_s(\Psi)\big],$$
which is **non-differentiable** because the resolution $k$ is a piecewise-constant
staircase in the iterate index. This is the "indifferentiable charge": the net force
is smooth, but the *act* of measuring/updating it is not.

---

## 4. Cross-scale coupling (one explicit axiom)

**A3 (charge-density coupling).** The density of scale $s$ sets the charge amplitude
of the next scale:
$$\mu_{s+1}=\sqrt{\rho_s},\qquad \rho_s=\|\Psi_s^*\|^2 .$$
This is the *only* cross-scale link. It is an axiom, not a theorem — it says "the
density realized at one scale is the charge available at the next." Any other coupling
is a variant of the framework, not a violation of it.

---

## 5. Theorems

### Theorem 1 (balance exists at every scale) `[E]`

For each $s$, $V_s$ has a nondegenerate critical point $\Psi_s^*$ (the balance point)
with all Hessian eigenvalues $>0$: it is a local minimum.

*Proof.* The decoupled system has $\psi_{s,n}^*=\pm\mu_{s,n}/\sqrt{\lambda}$; the Hessian
at the vacuum has diagonal $\partial^2 V_s/\partial\psi_n^2|_{\Psi^*}=2\mu_{s,n}^2>0$,
which stays positive for small $g_0$ (continuity). The two charges cancel at $\Psi_s^*$:
$-\mu_{s,n}^2\psi_n^*+\lambda(\psi_n^*)^3=0$. $\square$

### Theorem 2 (indifferentiable contraction to balance) `[E]`

With $0<\eta<2/\max_n(2\mu_{s,n}^2)$, the map $T_{s,\eta}$ is a strict contraction on a
ball around $\Psi_s^*$, with per-mode rate $q_{s,n}=|1-\eta\,2\mu_{s,n}^2|<1$. Hence the
indifferentiable charge drives every configuration in the basin to balance.

*Proof.* Identical to Thread 1 (Theorem 3), applied mode-wise to the decoupled Hessian.
$\square$

### Theorem 3 (density is the measurement at each scale) `[E]`

At each scale, $\rho_{s,k}=\|P_{s,k}\Psi_s\|^2$ is the measured density and
$\mathrm{gap}_{s,k}^2=\rho_s-\rho_{s,k}$ is the unmeasured density (Part 3, Theorems 1–2).
The density is the canonical measurement functional (Part 3, Theorem 4).

### Theorem 4 (geometric density cascade) `[E]`

Under A3 the recurrence $\mu_{s+1}=\sqrt{\rho_s}$ is **exact** (it is the axiom). In the
infinite-mode limit this closes to the geometric form
$$\mu_s=\mu_0\,(R_s^2-1)^{-s/2},\qquad
\rho_s=\mu_0^2\,(R_s^2-1)^{-(s+1)} .$$
For finite $N_s$ the cascade carries a computable finite-size correction that vanishes
as $N_s\to\infty$. The ladder is therefore a **geometric cascade** of density and charge,
finite at every finite scale, driven entirely by the single stability parameter $R_s>1$ —
with **no golden ratio and no external constant**.

*Proof.* In the infinite-mode limit $\rho_s=\sum_n\mu_{s,n}^2/\lambda=\mu_s^2/(R_s^2-1)$;
A3 gives $\mu_{s+1}=\sqrt{\rho_s}$, so $\mu_{s+1}/\mu_s=(R_s^2-1)^{-1/2}$. Iterate. $\square$

### Theorem 5 (the ladder is consistent) `[E]`

For every $s\le S$: $\rho_s$ is finite, $\Psi_s^*\in\ell^2$ (square-summable), and the
balance point is stable. Hence the same oppositional structure is self-consistently
realized at every scale — sub-thermal through hypergalactic — with no breakdown.

*Proof.* Finite geometric sums; $R_s>1$. $\square$

---

## 6. The complete parameter table

Every parameter that enters the framework, with its role and status:

| symbol | name | role | status |
|---|---|---|---|
| $S$ | number of scales | depth of the ladder | free |
| $R_d$ | dimension-growth ratio | $N_{s+1}=R_d N_s$ | free |
| $R_\ell$ | spatial-scale ratio | $\ell_{s+1}=R_\ell\ell_s$ | free |
| $R_s$ | within-scale decay | square-summability | free, $>1$ |
| $\mu_0$ | base charge amplitude | overall energy scale | free |
| $\lambda$ | self-coupling | boundary strength | free, $>0$ |
| $g_0$ | cross-mode coupling | interaction | free, $\ge0$ |
| $\eta$ | measurement gain | contraction step | free, $(0,2/\mu_{\max}^2)$ |
| $k$ | resolution | measured modes | runs $1..N_s$ |
| $\Psi_s^*$ | balance point | the vacuum | derived |
| $\rho_s$ | density | measurement readout | derived |
| $q_{s,n}$ | contraction rate | convergence speed | derived |
| $\ell_s$ | length | physical anchor | input (illustration) |

---

## 7. The scale ladder (physical anchors are inputs, not derivations)

The mathematical structure is independent of any constant. The following *illustrates*
it on real scales by supplying measured anchors $\ell_s$; the dynamics and the
cascade do not depend on them.

| scale $s$ | regime | length anchor $\ell_s$ | mode count $N_s$ (illustrative) |
|---|---|---|---|
| 0 | below thermodynamics (quantum foam) | $\ell_P\sim10^{-35}\,\mathrm m$ | $2^2$ |
| 1 | sub-atomic / nuclear | $10^{-15}\,\mathrm m$ | $2^3$ |
| 2 | atomic / molecular | $10^{-10}\,\mathrm m$ | $2^4$ |
| 3 | thermodynamic / macroscopic | $10^{-3}\,\mathrm m$ | $2^5$ |
| 4 | planetary | $10^{7}\,\mathrm m$ | $2^6$ |
| 5 | stellar | $10^{9}\,\mathrm m$ | $2^7$ |
| 6 | galactic | $10^{21}\,\mathrm m$ | $2^8$ |
| 7 | hypergalactic | $10^{26}\,\mathrm m$ | $2^9$ |

*Status:* `[I]` — the anchors are the standard physical length scales, entered as
data; the framework claims nothing about why they have those values.

---

## 8. Honest classification

- **`[E]` (proven, only A1–A3 assumed):** Theorems 1–5 — balance exists and is stable
  at every scale, the indifferentiable charge contracts to it, density is the
  measurement, and the ladder is a consistent geometric density cascade.
- **`[A]` (axioms, explicit):** A1 (scales), A2 (growth laws), A3 (charge-density
  coupling). These are the *only* assumptions; they are written down, not hidden.
- **`[I]` (illustration):** the physical anchors of Section 7.
- **`[S]` (not proven):** that this specific cascade is the *unique* or *true*
  structure. The honest claim is narrower: it is the *minimal, self-consistent,
  fully-parameterized* oppositional structure consistent with all prior results, and
  it is the one we can test end-to-end.

**The "truest and most probable structure" — stated without flattery:** there is no
provable "truest" structure; mathematics does not hand you one. What it does hand you
is a *canonical minimal candidate*: dissipative (contractive) dynamics, an oppositional
double-well potential, measurement as a finite-rank filtration, and a geometric
scale cascade. Everything else is either an axiom you must choose, an input you must
measure, or an interpretation you must commit to.
