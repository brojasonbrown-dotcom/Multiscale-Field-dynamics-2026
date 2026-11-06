# F2 — Full RDT Master Equation (corrected) `[A]` (collapse fixed point `[E]`)

## The corrected master equation

$$\frac{d}{dt}\rho_t=-\frac{i}{\hbar}[H,\rho_t]+\gamma_n\sum_{i\neq j}\big(-\rho_{ij}|i\rangle\langle j|\big)+\zeta_n\sum_i f_i(t)\big(|i\rangle\langle i|\rho_t|i\rangle\langle i|-\rho_t\big),$$

with
- $\gamma_n=\Gamma_0\phi^{-n}$ (scale-indexed decoherence),
- $\zeta_n=\kappa_0\phi^{-n}$ (scale-indexed stabilization),
- **$f_i(t)=\rho_{ii}(t)\cdot\max(0,S_{\max}-S(\rho_t))$** (corrected collapse weight — probability-weighted; vanishes for unpopulated states),
- $S(\rho_t)=-\mathrm{Tr}(\rho_t\log\rho_t)$, $S_{\max}=\ln d$.

## Verified property `[E]` (S06)
With the corrected $f_i$:
- pure states are **exact fixed points** (populated state has $|i\rangle\langle i|\rho|i\rangle\langle i|=\rho$, unpopulated states have $\rho_{ii}=0$),
- mixed superpositions lose off-diagonal (coherence) terms,
- the operator never drives pure states to non-physical admixtures.

## Not established `[OPEN]`
- The specific threshold value $\Omega_c=1/\phi^2$ is used as a *parameter*; its derivation is `[OPEN]` (the golden-ratio specialness is `[RETRACTED]` until a variational derivation exists).
- The scale indexing $\gamma_n,\zeta_n\propto\phi^{-n}$ is `[A]`, not derived.
- The continuum-limit identification of collapse with kink stabilization is `[OPEN]`.
