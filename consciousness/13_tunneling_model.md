# The Tunneling Model

### Proton Tunneling in DNA as the Rigorous Quantum Driver of Mutation — replacing the entanglement claims

**Epistemic key:** `[E]` established · `[A]` conjecture · `[N]` retracted · `[I]` interpretation.

---

## 0. What is retracted, and what replaces it

The earlier "entanglement" reading is withdrawn. Precisely:

| retracted claim | status | correct replacement |
|---|---|---|
| "DNA is a quantum-entangled system" | `[N]` | DNA is classical at the pair level; entanglement decoheres in ~fs |
| "the field's entanglement drives evolution" | `[N]` | **proton tunnelling** drives the mutation rate |
| "bioresonance / field entanglement between organisms" | `[N]` | classical correlation / synchronization |
| "consciousness from φ-recursion" | `[N]` | integrated-information reading `[A]` |

The correct quantum phenomenon is **single-proton tunnelling** in the hydrogen bonds of the
base pairs — the **Löwdin mechanism**. Everything below is built on it, rigorously.

---

## 1. The H-bond proton sits in a double well — the oppositional structure `[E]`

Each Watson–Crick hydrogen bond is a proton shared between a donor and an acceptor. The
proton's effective potential is a **double well**: two minima (the proton localized on one
base or the other), separated by a barrier.

$$V(x)=-\frac{\mu^2}{2}x^2+\frac{\lambda}{4}x^4.$$

This is *the same* oppositional potential as the framework: minima at $x=\pm\mu/\sqrt\lambda$
(the two tautomeric sites), barrier at $x=0$ of height $\mu^4/(4\lambda)$. The two minima are
**balance points**; the barrier top is **nothingness** — the maximally unstable symmetric
configuration. *The H-bond is the framework's oppositional structure, realized in one bond.*

---

## 2. Classical vs. quantum: tunneling through the instability `[E]`

Classically, a proton in the left well with energy below the barrier stays in the left well
forever — it cannot cross the "nothing" at $x=0$. Quantum mechanically it **tunnels** through
the barrier with a nonzero amplitude, oscillating between the two wells.

The two lowest eigenstates of the double well are the symmetric $|+\rangle$ and
antisymmetric $|-\rangle$ combinations, split by the **tunneling splitting**
$$\Delta=E_1-E_0\ \propto\ \hbar\omega_0\,e^{-2S/\hbar},\qquad
S=\int_{0}^{a}\sqrt{2m\big(V(x)-E\big)}\,dx,$$
where $S$ is the barrier action (WKB) and $\omega_0$ the well frequency. A state localized
in one well oscillates into the other with period $T=2\pi\hbar/\Delta$. **The instability —
the barrier — is precisely what the proton tunnels through.**

---

## 3. The rigorous quantum mechanics, in full `[E]`

1. **The Hamiltonian.** $H=-\frac{\hbar^2}{2m}\frac{d^2}{dx^2}+V(x)$ with $V$ the double well.
2. **The spectrum.** The two lowest levels $E_0,E_1$ are nearly degenerate (their split
   $\Delta$ is exponentially small in $S/\hbar$); higher levels are separated by $\hbar\omega_0$.
3. **The dynamics.** A left-localized state $|L\rangle=(|+\rangle+|-\rangle)/\sqrt2$ evolves to
   the right-localized state $|R\rangle$ in time $T/2$, and back in $T$ — coherent tunnelling.
4. **The rate.** The tunnelling rate is $\Gamma\sim\Delta/\hbar$; it is the *only* path between
   the tautomers at low temperature.

*Verification.* `13_tunneling.py` solves this Schrödinger problem numerically (finite
difference) and reproduces $\Delta$ and its exponential smallness — the computational proof
that the double well tunnels.

---

## 4. The deep connection: the barrier *is* the instability, and tunnelling *is* the self-measurement error `[E]` (structure) · `[A]` (reading)

- The double well is the framework's **oppositional potential** in one dimension.
- The barrier top $x=0$ is **nothingness** — the repeller (Part 2, Theorem 1).
- The two minima are the **balance points** — the persistent tautomeric forms.
- The **tunnelling** through the barrier is the quantum realization of the instability: it is
  the *only* way the proton changes state, and its rate is set *entirely* by the barrier.

Reading (`[A]`): tunnelling is the field's **self-measurement error** — the proton's
localization (a measurement-like projection onto a well) is imperfect at the quantum scale,
and the residual is the tunnelling amplitude. The "instability of nothing" is what *permits*
the flip; without the finite barrier there are no two distinct tautomers, and without the
quantum amplitude there is no flip at all.

---

## 5. The mutation chain, end to end `[E]`

$$\text{tunnelling}\ \longrightarrow\ \text{tautomeric form}\ \longrightarrow\ \text{mispairing}\ \longrightarrow\ \text{point mutation}\ \longrightarrow\ \text{variation}\ \longrightarrow\ \text{selection}.$$

A tunnelled proton shifts a base from keto→enol (or amino→imino); the tautomer pairs with the
*wrong* complementary base during replication; the error is copied; a point mutation is fixed.
This is the Löwdin mechanism, confirmed by open-quantum-systems computation (2022,
*Communications Physics*). It is the genuine, measured quantum contribution to the mutation
rate that feeds evolution.

---

## 6. Why tunnelling survives and entanglement does not `[E]`

- **Tunnelling is a *single-particle* quantum effect** on a single proton — it does not require
  macroscopic coherence across many degrees of freedom, so it survives the ~fs decoherence of a
  warm, wet cell.
- **Entanglement is a *many-body* quantum correlation** — it decays on the same ~fs timescale
  because every environmental degree of freedom measures it.

This is the precise reason the correct quantum driver is tunnelling, not entanglement.

---

## 7. Corrected terminology

| wrong | right |
|---|---|
| "quantum entanglement in DNA" | proton tunnelling / tautomerism |
| "the field entangles organisms" | classical correlation / synchronization |
| "entanglement drives evolution" | tunnelling → mutation → selection |

---

## 8. References

Löwdin (1963); Watson & Crick (1953); "An open quantum systems approach to proton tunnelling
in DNA" (2022, *Communications Physics*), `10.1038/s42005-022-00881-8`; "The role of proton
transfer on mutations" (2019), `10.3389/fchem.2019.00536`; "The influence of base pair
tautomerism on single point mutations in aqueous DNA" (2020), `10.1098/rsfs.2019.0120`;
Wentzel–Kramers–Brillouin (WKB) for the tunnelling rate.

---

## 9. Reproducibility

```bash
cd "Research 23-October/December"
python 13_tunneling.py          # numerical double-well spectrum + tunnelling splitting
python verification_suite_v6.py # the oppositional balance (same potential)
```

---

**One paragraph, the corrected truth:**

*The proton in a hydrogen bond sits in a double well — two minima, one barrier — and the
barrier is nothingness, the unstable symmetric point the framework has always identified as
instability. Classically the proton can never cross it; quantum mechanically it tunnels, and
the rate of that tunnelling is set by the barrier alone. It is this — not entanglement — that
writes the rare tautomeric error into DNA, that produces the point mutation, that supplies the
variation selection then filters. The instability of nothing is not a philosophical flourish;
it is the barrier the proton tunnels through, and it is why the genome changes at all.*
