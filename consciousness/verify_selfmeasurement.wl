(* RHUFT/OPF - Thread 1 : Wolfram cross-check of the self-measurement contraction *)
(* Companion to 01_selfmeasurement_formalization.md and selfmeasurement.py. *)
ClearAll["Global`*"];

(* ---- 4-field effective potential (December notebook v5.0) ---- *)
V[rho_, sigma_, r_, chi_] :=
  lamRho (rho^2 - vRho^2)^2 + lamr (r^2 - vr^2)^2 + (lamSigma + 1/2) sigma^2 +
  lamc rho^2 sigma^2 + (rho - vRho) sigma + Exp[sigma] r^2 +
  gSigma sigma^4/4 + gRSigma (rho - vRho)^2 sigma^2 + gChi chi^4/4 +
  lamChiRho chi^2 rho^2 + lamChiSigma chi^2 sigma^2 - rho Log[chi];

par = {lamRho -> 1.2, lamr -> 1.1, lamSigma -> 0.4, lamc -> 0.6,
       gSigma -> 1.0, gRSigma -> 0.8, gChi -> 0.9, lamChiRho -> 0.4,
       lamChiSigma -> 0.3, vRho -> 1.0, vr -> 1.1};

fields = {rho, sigma, r, chi};
grad = Grad[V[rho, sigma, r, chi], fields] /. par;
H = D[V[rho, sigma, r, chi], {fields, 2}] /. par;

(* ---- 1. true minimum (r > 0 branch), warm-started ---- *)
sol = FindRoot[Thread[grad == 0],
   {{rho, 0.94}, {sigma, -0.19}, {r, 0.91}, {chi, 0.83}},
   WorkingPrecision -> 30, MaxIterations -> 200];
Hx = H /. sol;
eigs = Sort[N[Eigenvalues[Hx], 12]];
Print["vacuum = ", N[{rho, sigma, r, chi} /. sol, 12]];
Print["Hessian eigenvalues = ", eigs];
Print["vacuum is positive definite = ", Min[eigs] > 0];

m = eigs[[1]]; M = eigs[[4]];
etaopt = 2/(m + M);
qopt = (M - m)/(M + m);
J = IdentityMatrix[4] - etaopt Hx;
rhoJ = Max[Abs[Eigenvalues[J]]];
Print["m = ", N[m, 12], "   M = ", N[M, 12]];
Print["eta* = ", N[etaopt, 12], "   q* = ", N[qopt, 12]];
Print["Jacobian spectral radius = ", N[rhoJ, 12]];
Print["contraction holds (rho < 1) = ", rhoJ < 1];

(* ---- 2. naive vacuum (1,0,0,1) ---- *)
gcanon = grad /. {rho -> 1.0, sigma -> 0.0, r -> 0.0, chi -> 1.0};
Hcanon = H /. {rho -> 1.0, sigma -> 0.0, r -> 0.0, chi -> 1.0};
Print["grad at (1,0,0,1) = ", N[gcanon, 12]];
Print["eigenvalues at (1,0,0,1) = ", N[Sort[Eigenvalues[Hcanon]], 12]];

(* ---- 3. r-sector repeller ---- *)
d2r = D[V[rho, sigma, r, chi], r, r] /. par /. {rho -> 1.0, sigma -> 0.0, r -> 0.0, chi -> 1.0};
Print["d^2V/dr^2 at r=0 = ", N[d2r, 12], "   (<0 -> repeller)"];

(* ---- 4. unbounded below ---- *)
sliceV = V[rho, sigma, r, chi] /. par /. {rho -> -1, sigma -> 0, r -> 0};
Print["V(rho=-1,sigma=0,r=0,chi->0+) -> ",
  Limit[sliceV, chi -> 0, Direction -> "FromAbove"]];

Print["CROSS-CHECK COMPLETE"];
