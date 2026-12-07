# 07_cascade.jl — independent Julia check (base Julia, no packages)
# Reproduces the geometric density cascade and the oppositional balance descent.

Rs = 1.3
lam0 = 1.0
mu0 = 1.0

rho_inf(mu) = mu^2 / (lam0 * (Rs^2 - 1))

println("=== Julia: geometric density cascade (infinite-mode limit) ===")
mu = mu0
for s in 0:6
    rho = rho_inf(mu)
    println("  s=$s  mu=", round(mu, digits=5), "  rho=", round(rho, digits=5))
    global mu = sqrt(rho)
end

# oppositional potential (single mode) + explicit gradient descent
V(psi, mu) = -0.5 * mu^2 * psi^2 + 0.25 * lam0 * psi^4
dV(psi, mu) = -mu^2 * psi + lam0 * psi^3

println("\n=== Julia: descent to the oppositional balance point (scale-adapted gain) ===")
function descend(muv)
    psi = 0.3
    eta = 0.9 / (2 * muv^2)
    for _ in 1:200
        psi = psi - eta * dV(psi, muv)
    end
    return psi
end
for muv in (1.0, 1.5, 2.0)
    expect = muv / sqrt(lam0)
    println("  mu=$muv:  psi* = ", round(descend(muv), digits=6), "   (analytic = ", round(expect, digits=6), ")")
end

println("\nDONE")
