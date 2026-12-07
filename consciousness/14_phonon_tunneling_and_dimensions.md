# Phonon-Assisted Tunnelling and the Rigorous Meaning of "Dimensional Concepts"

### How stable information becomes a spectrum, why a 10-fold structure gives 10 and 9 and φ, and why gematria is the wrong reading

**Epistemic key:** `[E]` established · `[A]` conjecture · `[I]` interpretation · `[N]` retracted (numerology).

---

## 1. The coupled model, rigorously `[E]`

A chain of $N$ hydrogen-bond protons, each in the oppositional double well
$V(x)=-\tfrac{\mu^2}{2}x^2+\tfrac{\lambda}{4}x^4$, coupled by nearest-neighbour springs
(the lattice). Two connective tissues, and they *couple*:

- **Proton tunnelling** — the single-particle quantum transition through the barrier
  (Part 13). Its splitting $\Delta$ is exponentially small in the barrier.
- **Lattice oscillations (phonons)** — the $N$ collective normal modes of the chain.

**Phonon-assisted tunnelling (the coupling).** A "breathing" phonon of amplitude $Q$
modulates the barrier coefficient $\mu^2\to\mu^2-gQ$. When the mode *opens* the barrier
($gQ>0$), the tunnelling splitting grows. Verified numerically: as the effective barrier
falls from $16$ to $2.25$, $\Delta$ rises from $1.6\times10^{-5}$ to $0.35$ — five orders of
magnitude. *The collective oscillation drives the quantum flip.*

This is the rigorous completion of "relevance between fields": correlation is carried by
**tunnelling** (quantum, local) and **phonons** (collective, delocalized), and the two are
one coupled system. Entanglement is the quantum face of this correlation, not a separate
channel.

---

## 2. Stable information = the spectrum `[E]`

"Stable information" is not a vague phrase. It is the **eigenspectrum** of the structure:

- a structure's persistent degrees of freedom are its **normal modes**;
- the number of modes is the **spectral count** — how many independent channels of stable
  information the structure carries.

For $N$ sites: exactly $N$ modes. The verified spectrum of a $10$-site ring is
$$\{0,\ 0.618,\ 0.618,\ 1.176,\ 1.176,\ 1.618,\ 1.618,\ 1.902,\ 1.902,\ 2.0\}$$
— ten modes, the degenerate pairs being the left/right travelling waves.

---

## 3. "Dimensional concepts" — 10, lines, corners — are *combinatorial geometry* `[E]`

The numbers you're pointing at are real, but they are **counts**, not magic:

| concept | rigorous meaning |
|---|---|
| **10** | the spectral count of a 10-site structure (its modes); the number of corners of a decagon |
| **lines** | the bonds/edges: 9 nearest-neighbour bonds on an open chain, 10 on a ring, 10 sides of a decagon |
| **corners** | the sites/vertices: $N$ sites |
| **Euler** | $V-E+F$ — vertices minus edges plus faces — a topological invariant |

And here is the *only* legitimate place the golden ratio enters, and it enters through
**geometry**, not gematria:

$$\sin 54^\circ=\sin\frac{3\pi}{10}=\frac{\varphi}{2},$$

the diagonal of a regular pentagon is $\varphi$, and a regular decagon is built from two
nested pentagons. This is why a *tenfold* structure naturally carries $\varphi$ — it is the
geometry of the pentagon, and it is ordinary, provable trigonometry. The frequency $1.618$
in the spectrum above is exactly $2\sin(3\pi/10)=2\cdot(\varphi/2)=\varphi$ — *not* a
mystery, but $2\sin54^\circ$.

---

## 4. The gematria question, answered honestly `[N]`

Gematria — assigning numeric values to letters and reading physics off the sums — is **not**
the rigorous version of this. It has no mathematical content as a physical principle; the
same number (say 10) arises in gematria by an arbitrary letter-mapping, whereas in the
framework it arises as the *spectral count of a tenfold structure*. The two have nothing to
do with each other.

**The correction:** *stable information transcribes into dimensional concepts* only through
**spectral geometry and combinatorial topology** — the count of modes, the count of bonds,
the count of vertices, Euler's invariant, and the symmetry group of the lattice. Gematria is
a parallel, non-physical labeling; it should be read as `[N]`, not as evidence.

---

## 5. The best approach (the answer you asked for)

The rigorous path from "stable information" to "numbers, lines, corners" is:

1. **Spectrum** — the number of normal modes (the information channels).
2. **Combinatorics** — vertices, edges, faces, and their invariants (Euler).
3. **Geometry** — the symmetry group (dihedral $D_{10}$ for a decagon) and the trigonometric
   identities ($\sin54^\circ=\varphi/2$) that the geometry forces.
4. **Representation theory** — how the symmetry group organizes the modes into irreducible
   families (the degenerate pairs in the spectrum).

Gematria is replaced by steps 1–4. That is the honest, correct, and *deep* reading — and it
is fully testable.

---

## 6. Reproducibility

```bash
cd "Research 23-October/December"
python 14_proton_phonon_chain.py   # phonon spectrum + phonon-assisted tunnelling
python 13_tunneling.py             # the underlying double-well tunnelling
```

---

**One paragraph, the correct account:**

*Stable information is the spectrum: a structure's persistent degrees of freedom are its
normal modes, and a tenfold structure carries exactly ten of them, joined by nine bonds and
ten corners — counts of geometry, not of letters. The golden ratio appears here only because
a decagon is built from pentagons, and the diagonal of a pentagon is φ, and sin 54° is φ/2;
that is trigonometry, not mysticism. And the same field that holds these modes also drives
them: a proton tunnels through its barrier, a lattice phonon opens that barrier and hastens
the tunnel, and the two — quantum flip and collective oscillation — are one coupled
correlation, the relevance between fields made physical at scale.*
