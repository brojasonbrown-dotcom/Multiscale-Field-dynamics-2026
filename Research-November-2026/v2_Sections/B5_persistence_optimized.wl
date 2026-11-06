(* ===================================================================== *)
(* B5 -- PERSISTENCE-OPTIMIZED EFFECTIVE POTENTIAL (honest, exact)        *)
(* Substituting psi_* = rho - nu + a removes psi and renormalizes the     *)
(* 4-field mass matrix. The eigenvalue m0^2 - g survives; the eigenvectors *)
(* are mixed by the h and s couplings (the fields do NOT simply decouple).*)
(* ===================================================================== *)

ClearAll["Global`*"];
$Assumptions = And[Element[{m0,g,h,s},Reals], m0>0, g>=0, h>=0, s>=0];

V5[\[Rho]_,\[Nu]_,a_,R_,\[Psi]_] := m0^2/2 (\[Rho]^2+\[Nu]^2+a^2+R^2+\[Psi]^2) - g \[Rho] \[Nu] - h \[Psi] (\[Rho]-\[Nu]) - s \[Psi] R;

psiStar = \[Rho] - \[Nu] + a;
Veff = FullSimplify[V5[\[Rho],\[Nu],a,R,psiStar], Assumptions->$Assumptions];
Heff = FullSimplify[D[Veff, {{\[Rho],\[Nu],a,R},2}] /. {\[Rho]->0,\[Nu]->0,a->0,R->0}, Assumptions->$Assumptions];
Print["[B5] effective 4-field Hessian = ", MatrixForm[Heff]];

(* CHECK 1: eigenvalue m0^2 - g survives (numeric, tolerance) ------------ *)
params = {m0->2, g->0.5, h->0.3, s->0.4};
eigNum = Sort[Eigenvalues[Heff /. params]];
m0sqMinusG = (m0^2 - g) /. params;
survives = Min[Abs[eigNum - m0sqMinusG]] < 10^-8;
Print["[B5] eigenvalues (m0=2,g=.5,h=.3,s=.4) = ", N[eigNum]];
Print["[B5] eigenvalue m0^2 - g = 3.5 survives: ", survives];

(* CHECK 2: trace invariant = sum of eigenvalues ------------------------- *)
traceH = FullSimplify[Tr[Heff], Assumptions->$Assumptions];
traceNum = Tr[Heff /. params];
traceEigNum = Total[eigNum];
traceOK = Chop[traceNum - traceEigNum] == 0;
Print["[B5] Tr(Heff) = ", traceH];
Print["[B5] Tr(Heff) == sum of eigenvalues (numeric): ", traceOK];

(* CHECK 3: persistence substitution ALONE couples (rho,nu,a) via psi^2 --- *)
reducedH = Heff /. {g->0,h->0,s->0};
expectedReduced = {{2 m0^2, -m0^2, m0^2, 0}, {-m0^2, 2 m0^2, -m0^2, 0}, {m0^2, -m0^2, 2 m0^2, 0}, {0,0,0,m0^2}};
reducedOK = reducedH === expectedReduced;
Print["[B5] g=h=s=0 -> persistence alone couples (rho,nu,a): ", reducedOK];

Print["[B5-COMPLETE] Persistence optimization renormalizes the 4-field mass matrix; m0^2 - g survives, eigenvectors mix."];
