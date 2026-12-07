# 03 — Density Is Measurement

### A proof of everything provable, and a precise label on the one thing that is a definition

**Epistemic key:** `[E]` proven · `[D]` definition · `[P]` postulate · `[A]` interpretation.

---

## 0. Disambiguation — the sentence splits into four claims

"Prove that the density of the field is measurement" is **not** one statement. If we
are honest it splits into four, and they have *different* logical status:

| # | precise statement | status |
|---|---|---|
| S1 | measurement *decomposes* density: total density = measured density + unmeasured density, and the measurement gap **is** the unmeasured density | **`[E]`** provable (pure identity) |
| S2 | density $\rho=\|\Psi\|^2$ is the **unique** functional that behaves like a measurement (positivity, additivity on independent directions, no privileged mode, continuity) | **`[E]`** provable (characterization) |
| S3 | in the quantum formalism, a *measurement assignment* is in one-to-one correspondence with a *density operator* | **`[E]`** proven (Gleason's theorem, cited) |
| S4 | the field's density **literally is** the act of measurement in reality | **`[D]`** — a *definition/commitment*, not a theorem |

This document proves S1–S3 and states S4 explicitly as the definition it is. That is
the honest content of "no assumption": every assumption below is written down and
minimal; nothing physical is smuggled in.

---

## 1. Setup (explicit, minimal assumptions)

**A0 (Hilbert space).** Possibilities form a separable real Hilbert space
$\mathcal H=\ell^2(\mathbb N)$ with the standard basis $\{e_n\}$ and inner product
$\langle\cdot,\cdot\rangle$.

**A1 (measurement filtration).** For each integer $k\ge1$, $P_k$ is the orthogonal
projection onto $\operatorname{span}\{e_1,\dots,e_k\}$. $P_k$ is the *measurement at
resolution $k$*; it has finite rank $k$.

**A2 (density).** The density functional is
$$\rho(\Psi)=\|\Psi\|^2=\sum_n\psi_n^2,\qquad \rho_k(\Psi)=\|P_k\Psi\|^2=\sum_{n\le k}\psi_n^2.$$

That is the *entire* assumption set. No potential, no metric, no coupling, no
golden ratio, no spacetime — only a Hilbert space, a filtration of projections, and
the squared norm.

---

## 2. The theorems

### Theorem 1 (density decomposes under measurement) `[E]`

For every $\Psi\in\mathcal H$ and every $k$:
$$\rho(\Psi)=\rho_k(\Psi)+\big\|(\mathrm{Id}-P_k)\Psi\big\|^2 .$$

*Proof.* $P_k\Psi\perp(\mathrm{Id}-P_k)\Psi$, so by the Pythagorean identity in Hilbert
space, $\|\Psi\|^2=\|P_k\Psi\|^2+\|(\mathrm{Id}-P_k)\Psi\|^2$. $\square$

This is the first half of S1: **measurement is the operation that splits density into
a measured part and an unmeasured part.**

### Theorem 2 (the measurement gap is the unmeasured density) `[E]`

Define the measurement gap $\mathrm{gap}_k(\Psi)=\|(\mathrm{Id}-P_k)\Psi\|$. Then
$$\mathrm{gap}_k(\Psi)^2=\rho(\Psi)-\rho_k(\Psi),$$
i.e. the gap **is** the square root of the unmeasured density.

*Proof.* Immediate from Theorem 1. $\square$

So "measurement is open" (the property established in Part 2) and "density" are the
same fact viewed two ways: the residual possibility is exactly the residual density.

### Theorem 3 (measurement accumulates density monotonically) `[E]`

For fixed $\Psi$, $\rho_k(\Psi)$ is nondecreasing in $k$ and $\rho_k(\Psi)\to\rho(\Psi)$.
The measurement process converts unmeasured density into measured density, monotonically,
and recovers all of it only in the limit $k\to\infty$.

*Proof.* $\rho_k$ is a partial sum of the nonnegative series $\sum\psi_n^2$; it is
monotone and converges to the full sum. $\square$

### Theorem 4 (density is the unique measurement functional) `[E]`

Let $F:\mathcal H\to\mathbb R$ satisfy the four *measurement axioms*:

1. **(Positivity)** $F(\Psi)\ge0$ and $F(\Psi)=0\iff\Psi=0$;
2. **(Homogeneity)** $F(c\Psi)=c^2F(\Psi)$ for all $c\in\mathbb R$;
3. **(Orthogonal additivity)** $F(\Psi+\Phi)=F(\Psi)+F(\Phi)$ whenever
   $\langle\Psi,\Phi\rangle=0$;
4. **(Permutation invariance)** $F$ is unchanged by any relabeling of the mode indices;
5. **(Continuity)** $F(\Psi^{(m)})\to F(\Psi)$ whenever $\Psi^{(m)}\to\Psi$ in $\ell^2$.

Then there is a constant $\lambda>0$ with $F(\Psi)=\lambda\|\Psi\|^2=\lambda\,\rho(\Psi)$.
**Up to an overall scale, density is the only functional that behaves like a
measurement.**

*Proof.* By (2) and (3), the polarization
$B(\Psi,\Phi)=\tfrac14\big[F(\Psi+\Phi)-F(\Psi-\Phi)\big]$ is a symmetric bilinear form
with $F(\Psi)=B(\Psi,\Psi)$. Since $e_n\perp e_m$ for $n\neq m$, (3) gives
$$B(e_n,e_m)=\tfrac14\big[F(e_n+e_m)-F(e_n-e_m)\big]
=\tfrac14\big[(F(e_n)+F(e_m))-(F(e_n)+F(e_m))\big]=0,$$
so $B$ is diagonal: $B(\Psi,\Phi)=\sum_n a_n\psi_n\phi_n$ with $a_n=F(e_n)\ge0$. By (4),
$a_n=a_m$ for all $n,m$, so $a_n=\lambda$, giving $F(\Psi)=\lambda\sum_n\psi_n^2=\lambda\|\Psi\|^2$.
(5) extends the identity from the dense finitely-supported subspace to all of $\ell^2$;
(1) forces $\lambda>0$. $\square$

This proves S2: **density is not an arbitrary choice — it is forced by the four axioms
that capture the very meaning of "measuring independent possibilities without
privileging any of them."**

### Theorem 5 (density is the complete scalar content of a measurement) `[E]`

At resolution $k$, the measurement output is the projected state $P_k\Psi$. The only
scalar that is invariant under every rotation of the measured $k$-dimensional subspace
is its norm $\rho_k=\|P_k\Psi\|^2$. Hence **the density is the rotation-invariant
scalar that a measurement reports.**

*Proof.* A rotation $U$ of $\operatorname{span}\{e_1,\dots,e_k\}$ sends $P_k\Psi$ to
$UP_k\Psi$; the only function of $P_k\Psi$ with $f(UP_k\Psi)=f(P_k\Psi)$ for all such
$U$ is a function of $\|P_k\Psi\|$, i.e. of $\rho_k$ (standard: the orbits of the
orthogonal group on the sphere are the norm-level sets). $\square$

### Theorem 6 (density operator ⟷ measurement assignment — Gleason) `[E]`, cited

**Gleason's theorem (1957; trace-class extension).** Let $\mathcal H$ be a separable
Hilbert space of dimension $\ge3$, and let $\mu$ be a **bounded, countably additive**
map from the projections of $\mathcal H$ to $[0,1]$ (i.e. $\mu(I)=1$ and
$\mu\!\left(\sum_i P_i\right)=\sum_i\mu(P_i)$ for any countable family of
pairwise-orthogonal projections). Then $\mu$ is of the form
$$\mu(P)=\operatorname{Tr}(\rho P)$$
for a **unique** density operator $\rho$ — a positive, **trace-class** operator with
$\operatorname{Tr}\rho=1$ (the trace-class requirement is what makes $\rho$ a bona-fide
density operator rather than merely a bounded operator).

*Reading.* A "measurement assignment" (a self-consistent rule for assigning a
probability to every possible measurement) **is** a density operator, and vice-versa.
This is the strongest existing rigorous statement of "density is measurement," and it
is a theorem *within* the projection-lattice axioms of quantum mechanics (the axioms
are the two displayed conditions — no more).

*Status.* Stated here for completeness; the proof is Gleason's and is not re-derived.
The "easy direction" (every $\rho$ yields a valid $\mu$ via the trace) is verified
numerically in the companion script.

---

## 3. What was tested (companion script `density_measurement.wl`)

The Wolfram script verifies, for a concrete random configuration on $N=12$ modes:

1. **Theorem 1/2** — $\rho=\rho_k+\mathrm{gap}_k^2$ holds to machine precision for
   every $k$, and $\mathrm{gap}_k=\sqrt{\rho-\rho_k}$ (the gap *is* the unmeasured density).
2. **Theorem 3** — $\rho_k$ is monotone nondecreasing and $\rho_k\to\rho$.
3. **Theorem 4** — a symmetric quadratic form with an off-diagonal coupling $c\neq0$
   *violates* orthogonal additivity (explicit counterexample $e_1+e_2$), while only the
   diagonal, permutation-invariant form reproduces $\lambda\|\Psi\|^2$.
4. **Theorem 6 (easy direction)** — a density operator $\rho$ on $\dim=3$ yields
   $0\le\operatorname{Tr}(\rho P)\le1$ and sums to $1$ over a complete orthogonal set of
   projections (the Born/Gleason consistency check).

---

## 4. Honest classification

- **Proven here (`[E]`):** S1 (Theorems 1–3) and S2 (Theorem 4), with only A0–A2 as
  assumptions. These are elementary Hilbert-space facts, but they are *exactly* the
  claim "measurement and density are the same object" made precise.
- **Proven elsewhere (`[E]`, cited):** S3 (Gleason).
- **A definition, not a theorem (`[D]`):** S4 — "density literally is measurement in
  reality." It cannot be *derived* from mathematics alone; mathematics shows only that
  density is the *canonical measurement functional* and that the density operator is
  *equivalent to* a measurement assignment. Adopting S4 is a definitional commitment
  of the ontology, and it should be labeled as such so it is never mistaken for a
  result.

**The precise bottom line.** You can prove: *density is the unique, forced,
measurement-compatible functional, and measurement is nothing other than the
filtration that decomposes density into measured and unmeasured parts.* You cannot
prove — but you may *define* — that this identity is what reality is. Keeping those two
apart is the whole difference between rigor and numerology.
