# 06 — Grounding the Cascade: Correspondence to Established Renormalization Physics

### The framework's relevance classification, mapped onto what physics already knows

**Status.** This document does **not** derive physics and does **not** import physics
into the framework. It establishes a **correspondence**: the qualitative structure of
the framework's scale cascade is *the same* as three well-established renormalization
phenomena. A correspondence is a consistency check, not a proof of identity — and it is
labeled as such throughout.

---

## 1. What the framework predicts (recap)

The cross-scale map is $M(\mu)=c\,\mu$ with $c=\big(\lambda_0(R_s^2-1)\big)^{-1/2}$
(Part 4, Theorem 4; Part 5, §3). Its stability classes are:

| class | condition | behavior of the charge amplitude |
|---|---|---|
| **relevant** | $c>1\iff R_s^2<1+\tfrac1{\lambda_0}$ | $\mu_s\to\infty$ — density cascades to **large scales** (infrared) |
| **marginal** | $c=1\iff R_s^2=1+\tfrac1{\lambda_0}$ | $\mu_s$ frozen (scale invariant) |
| **irrelevant** | $c<1\iff R_s^2>1+\tfrac1{\lambda_0}$ | $\mu_s\to0$ — density dies in the infrared |

The cascade is a **self-similar** orbit $\mu_s=\mu_0 c^s$.

---

## 2. Correspondence 1 — Wilson renormalization group

Wilson's RG classifies operators by how a coupling $g$ transforms under a length
rescaling $\ell\to b\ell$: $g'=b^{y}g$, with scaling dimension $y$.

- $y>0$ → **relevant** ($g$ grows in the infrared; drives the flow away from the fixed point).
- $y<0$ → **irrelevant** ($g$ decays; irrelevant detail).
- $y=0$ → **marginal**.

This is *identical in form* to the framework's $M(\mu)=c\,\mu$: the parameter $c$ plays
the role of the scaling factor $b^{y}$, and "relevant" means the same thing in both — a
quantity that grows toward large scales. The framework's $R_s$ is the analog of the
control parameter that decides relevance.

**Correspondence 1.** The framework's relevance classification is the *same trichotomy*
(relevant / marginal / irrelevant) as Wilson's, with $c\leftrightarrow b^y$ and
$R_s\leftrightarrow$ (coupling/geometry control). This is a structural identity, not an
accident of notation.

*Reference.* K. G. Wilson, *Renormalization group and critical phenomena*, Phys. Rev. B
**4**, 3174, 3184 (1971).

---

## 3. Correspondence 2 — the turbulence energy cascade

The canonical "structure at every scale" in physics is the turbulent cascade.

- **Richardson (1922):** "big whirls have little whirls that feed on their velocity" —
  energy is handed down a hierarchy of scales.
- **Kolmogorov (1941):** in the inertial range the cascade is **self-similar** and the
  energy flux $\varepsilon$ is scale-independent; the energy spectrum is
  $E(k)=C\varepsilon^{2/3}k^{-5/3}$.
- **Kraichnan (1967):** in **2D** turbulence the energy cascades *inversely* — from
  small scales **up** to large scales (the inverse cascade), while enstrophy cascades
  forward.

The framework's geometric cascade $\rho_s=\mu_0^2(R_s^2-1)^{-(s+1)}$ is a
**scale-invariant density flux** — the exact mathematical analog of Kolmogorov's
constant-$\varepsilon$ cascade. And the framework's **relevant** class ($c>1$, density
moving to large scales) is the analog of Kraichnan's **inverse cascade**; its
**irrelevant** class is the analog of the direct (forward) cascade.

**Correspondence 2.** The framework reproduces the two-sided cascade structure of
turbulence (a scale-invariant self-similar flux, with a "forward" and an "inverse"
direction selected by a single control parameter), in the same qualitative form.

*References.* L. F. Richardson (1922), *Weather Prediction by Numerical Process*;
A. N. Kolmogorov, *Dokl. Akad. Nauk SSSR* **30**, 301 (1941); R. H. Kraichnan,
*Phys. Fluids* **10**, 1417 (1967); U. Frisch, *Turbulence* (1995), §7–9.

---

## 4. Correspondence 3 — QCD: asymptotic freedom and confinement

The strong coupling $\alpha_s(\mu)$ runs with scale. It is **asymptotically free** in
the ultraviolet ($\alpha_s\to0$ as scale $\to0$) and **grows in the infrared**
($\alpha_s\to\infty$ at long distance, the mechanism of confinement). This is the
cleanest physical instance of a coupling that is "irrelevant" in the UV and "relevant"
in the IR — i.e. it crosses from $c<1$ behavior to $c>1$ behavior as scale runs.

The framework's single parameter $c$ can sit on either side of $1$, and $c=1$ is a
boundary; QCD's running coupling crossing from weak (UV) to strong (IR) is the same
*qualitative* crossing. The framework does not predict the crossing point — it only
exhibits the same two regimes and the same boundary.

**Correspondence 3.** The relevant/irrelevant dichotomy of the framework is the same
dichotomy that QCD exhibits as a running coupling, including the existence of a
marginal boundary.

*Reference.* D. J. Gross, F. Wilczek (1973) and H. D. Politzer (1973), asymptotic
freedom.

---

## 5. What this establishes — and what it does not

**Established (honestly).** The framework's relevance classification is **not** an
isolated, invented trichotomy. It is *the same trichotomy* that appears in Wilson's RG,
in turbulence (forward vs. inverse cascade), and in QCD (UV vs. IR running). This is a
genuine, non-trivial consistency check: the framework's qualitative structure is the
qualitative structure of real renormalization physics, reached *without* importing that
physics (only a Hilbert space, an oppositional potential, a filtration, and one
cross-scale axiom).

**Not established (and not claimed).** That the framework's parameter $c$ *equals* any
measured running coupling, or that the specific value $R_s=1.3$ corresponds to any real
system. The correspondence is at the level of **structure (the trichotomy and the
self-similar cascade), not of numbers.**

---

## 6. The concrete, testable consequence of the correspondence

The correspondence yields a precise falsifiable statement that *could* be checked when
live literature access is restored:

> **Prediction.** Any real system described by this framework's relevant regime
> ($R_s^2<1+1/\lambda_0$) must exhibit, in its infrared: (i) a **self-similar**
> (geometric) growth of a conserved density; (ii) a **scale-invariant flux** (a
> Kolmogorov-like constant); and (iii) a **two-sided** cascade with a single control
> parameter selecting direction. Conversely, a system in the irrelevant regime must
> show density dying out at large scales.

The three correspondences above already confirm (i)–(iii) are the *right* signatures
to look for, because they are exactly the signatures that distinguish forward vs.
inverse cascades and relevant vs. irrelevant operators in established physics.

---

## 7. Status

- **`[E]`:** the mathematical trichotomy and its closed form (Parts 4–5).
- **`[C]` (correspondence, new label):** Sections 2–4 — structural identity with Wilson
  RG, turbulence, and QCD, asserted at the level of structure and cited to classical
  references.
- **`[S]`:** the predictive reading of Section 6, pending live-literature check.

---

## 8. Live grounding (retrieved via OpenAlex, 2026-12-07)

The correspondences were checked against literature metadata retrieved live
(`curl` → OpenAlex → `jq`). Representative DOIs:

**Correspondence 2 — RG ↔ turbulence:**
- Zhou, *Renormalization group theory for fluid and plasma turbulence*, Phys. Rep. (2009), `10.1016/j.physrep.2009.04.004` — the canonical RG↔turbulence bridge.
- *Functional renormalization-group approach to decaying turbulence* (2013), `10.1088/1742-5468/2013/04/p04014`.

**Correspondence 2 — inverse cascade = the "relevant" (infrared) direction:**
- *Inverse energy cascade in two-dimensional turbulence* (2000), `10.1103/physreve.61.r29`.
- *Inverse energy cascade in stationary two-dimensional homogeneous turbulence* (1994), `10.1103/physrevlett.72.1475`.

**Correspondence 3 — QCD ultraviolet/infrared running:**
- *Dynamical chiral symmetry breaking in QCD with confinement and asymptotic freedom* (1988), `10.1016/0370-2693(88)91087-8`.

These confirm the **existence and standing** of the exact phenomena the trichotomy maps
onto (relevant/irrelevant operators, forward/inverse cascades, UV/IR running). They are
cited as **evidence of correspondence, not as derivations** — the framework still claims
no equality with any specific measured running coupling.
