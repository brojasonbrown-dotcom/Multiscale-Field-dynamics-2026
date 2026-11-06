(* ===================================================================== *)
(* OPF TEST SCAFFOLDS for the placeholder notebooks                       *)
(* NB1, NB3, NB4, NB5 (5A), NB7 currently contain NO runnable Input cells *)
(* (verified by cell extraction). These are test structures to fill in,   *)
(* written explicitly as scaffolds -- NOT extracted code and NOT claimed  *)
(* as computed results.                                                   *)
(* ===================================================================== *)

(* --------------------------------------------------------------------- *)
(* NB1 scaffold: vacuum dispersion of the reduced 3-field model.          *)
(* NOTE: NB1's stated test queue is ALREADY fully implemented and runnable*)
(* in the extracted file NB2_reduced_3field.wl (Sections 2-11). Use that  *)
(* file. The only NB1-specific add-on below is the residual check.        *)
(* --------------------------------------------------------------------- *)

ClearAll["Global`*"];
$Assumptions = And[
  Element[{t,x,y,z,c,\[Alpha],\[Beta],\[Mu],q},Reals],
  c>0,\[Alpha]>0,\[Beta]>0,\[Mu]>0
];
spatial = {x,y,z};
box[f_] := (1/c^2) D[f,{t,2}] - Total[D[f,{#,2}]& /@ spatial];

(* quadratic EL equations from NB2 (verified): *)
(*   \[Alpha] box[u] + v == 0 *)
(*   \[Beta]  box[v] + u == 0 *)
(*   \[Mu]    box[w] + 2 w == 0 *)

(* Plane-wave stiffness matrix K(q), q = w^2/c^2 - k^2 *)
KofQ[q_] := {{-\[Alpha] q, 1, 0}, {1, -\[Beta] q, 0}, {0, 0, -\[Mu] q + 2}};
detK = Factor[Det[KofQ[q]]];
qRoots = Solve[detK == 0, q];
kCrit = (\[Alpha] \[Beta])^(-1/4);

Print["NB1 residual check targets:"];
Print["  det K(q) = ", detK];
Print["  q-roots   = ", qRoots];
Print["  k_crit    = ", kCrit];
Print["  expected branches: q = 2/\[Mu] (r), q = +/- 1/Sqrt[\[Alpha]\[Beta]] (mixed)"];

(* Residual check: substitute each branch back and verify the stiffness
   matrix has a nontrivial null vector (mode residual). *)
modeVectors = {
  {0, 0, 1},                                   (* r-sector *)
  {1, Sqrt[\[Alpha]/\[Beta]], 0},              (* mixed + *)
  {1, -Sqrt[\[Alpha]/\[Beta]], 0}              (* mixed - *)
};
branchQs = {2/\[Mu], 1/Sqrt[\[Alpha]\[Beta]], -1/Sqrt[\[Alpha]\[Beta]]};
residualCheck = Table[
  FullSimplify[KofQ[branchQs[[i]]] . modeVectors[[i]]],
  {i, 1, 3}
];
Print["Mode residuals K(q).v (should be {0,0,0} each): ", residualCheck];


(* --------------------------------------------------------------------- *)
(* NB3 scaffold: canonical stress-energy tensor, sign convention, and     *)
(* positive energy density for the reduced 3-field model.                 *)
(* --------------------------------------------------------------------- *)

ClearAll["Global`*"];
$Assumptions = And[Element[{t,x,y,z,c,\[Alpha],\[Beta],\[Mu]},Reals],
  c>0,\[Alpha]>0,\[Beta]>0,\[Mu]>0];
spatial = {x,y,z};
gradSq[f_] := (1/c^2) D[f,t]^2 - Total[D[f,#]^2& /@ spatial];

\[Rho]f = \[Rho][t,x,y,z]; \[Chi]f = \[Chi][t,x,y,z]; rf = r[t,x,y,z];

(* positive-energy (canonical) Lagrangian *)
L = (\[Alpha]/2) gradSq[\[Rho]f] + (\[Beta]/2) gradSq[\[Chi]f] + (\[Mu]/2) gradSq[rf]
    - (\[Rho]f Log[\[Chi]f] + \[Chi]f rf^2);

(* old sign-reversed Lagrangian *)
Lold = (\[Rho]f Log[\[Chi]f] + \[Chi]f rf^2)
     - (\[Alpha]/2) gradSq[\[Rho]f] - (\[Beta]/2) gradSq[\[Chi]f] - (\[Mu]/2) gradSq[rf];

Print["NB3 sign check  L == -L_old : ", FullSimplify[L == -Lold]];

(* canonical momenta *)
\[Pi]\[Rho] = FullSimplify[D[L, D[\[Rho]f,t]]];
\[Pi]\[Chi] = FullSimplify[D[L, D[\[Chi]f,t]]];
\[Pi]r     = FullSimplify[D[L, D[rf,t]]];

(* Hamiltonian density *)
H = FullSimplify[\[Pi]\[Rho] D[\[Rho]f,t] + \[Pi]\[Chi] D[\[Chi]f,t] + \[Pi]r D[rf,t] - L];

(* Canonical stress-energy: with signature (+,-,-,-), the energy density
   T^00 = sum_i pi_i d0 phi_i - L = H. *)
T00 = FullSimplify[
  Sum[D[L, D[f, t]] D[f, t], {f, {\[Rho]f, \[Chi]f, rf}}] - L
];
Print["NB3 energy density  T^00 == H : ", FullSimplify[T00 == H]];
Print["NB3 kinetic sector of H = ", Expand[H - (\[Rho]f Log[\[Chi]f] + \[Chi]f rf^2)],
  "   (must be positive definite)"];


(* --------------------------------------------------------------------- *)
(* NB4 scaffold: positive-definite vacuum design via Sylvester minors.    *)
(* NOTE: NB5B_stabilized_vacuum.wl Sections 2-3 already implement this for*)
(* the stabilized potential; run that file. The scaffold below isolates   *)
(* the Sylvester criterion on an arbitrary symmetric 3x3 Hessian.          *)
(* --------------------------------------------------------------------- *)

ClearAll[m11, m12, m13, m22, m23, m33];
M = {{m11, m12, m13}, {m12, m22, m23}, {m13, m23, m33}};
d1 = m11;
d2 = Det[M[[1;;2,1;;2]]];
d3 = Det[M];
Print["NB4 Sylvester criterion (positive definite iff all > 0):"];
Print["  \[CapitalDelta]1 = ", d1];
Print["  \[CapitalDelta]2 = ", d2];
Print["  \[CapitalDelta]3 = ", d3];
Print["  (positive semidefinite with symmetry-protected zero modes allows = 0.)"];


(* --------------------------------------------------------------------- *)
(* NB5 scaffold: finite-energy static localized solutions (soliton/kink). *)
(* NOTE: NB5B_stabilized_vacuum.wl Sections 7-14 implement the kink and   *)
(* domain-wall tests. The one-field kink benchmark is isolated below.     *)
(* --------------------------------------------------------------------- *)

ClearAll[\[Alpha], \[Lambda], v, x];
(* one-field double-well potential  V = \[Lambda](\[Phi]^2-v^2)^2 *)
kink[x_] := v Tanh[v Sqrt[2 \[Lambda]/\[Alpha]] x];
kinkEq = FullSimplify[
  \[Alpha] D[kink[x], {x,2}] == D[\[Lambda] (\[Phi]^2 - v^2)^2, \[Phi]] /. \[Phi] -> kink[x]
];
kinkEnergy = Integrate[
  (\[Alpha]/2) D[kink[x],x]^2 + \[Lambda] (kink[x]^2 - v^2)^2,
  {x, -Infinity, Infinity},
  Assumptions -> \[Alpha] > 0 && \[Lambda] > 0 && v > 0
];
Print["NB5 one-field kink solves reduced static equation : ", kinkEq];
Print["NB5 one-field kink energy = ", kinkEnergy,
  "   (compare 4 Sqrt[2] v^3 Sqrt[\[Alpha]\[Lambda]] / 3)"];


(* --------------------------------------------------------------------- *)
(* NB7 scaffold: covariant minimal coupling to a FIXED background, and    *)
(* the local eikonal reduction of the five-field spectrum.                *)
(* This is a structure to fill/verify -- NB7 has no runnable Input cells. *)
(* --------------------------------------------------------------------- *)

ClearAll["Global`*"];
coords = {t,x,y,z};
n = 4;

(* fixed background metric g (symmetric) and inverse *)
gmat = Table[If[i==j, Subscript[g,i,i][t,x,y,z], (Subscript[g,i,j][t,x,y,z]+Subscript[g,j,i][t,x,y,z])/2],
             {i,1,n},{j,1,n}];
gmat = (gmat + Transpose[gmat])/2;
gdet = Det[gmat];
ginv = Inverse[gmat];

fields = {\[Rho][t,x,y,z], \[Nu][t,x,y,z], a[t,x,y,z], R[t,x,y,z], \[Psi][t,x,y,z]};
alphas = {\[Alpha]\[Rho], \[Alpha]\[Nu], \[Alpha]a, \[Alpha]R, \[Alpha]\[Psi]};

(* quadratic five-field potential (same coupling pattern as NB6) *)
V5 = (m\[Rho]^2/2) fields[[1]]^2 + (m\[Nu]^2/2) fields[[2]]^2 + (ma^2/2) fields[[3]]^2
   + (mR^2/2) fields[[4]]^2 + (m\[Psi]^2/2) fields[[5]]^2
   - g1 fields[[1]] fields[[2]] - g2 fields[[1]] fields[[3]] - g3 fields[[2]] fields[[3]]
   - g4 fields[[5]] (fields[[1]] - fields[[2]]) - g5 fields[[5]] fields[[3]]
   - g6 fields[[5]] fields[[4]];

(* minimally coupled kinetic sector *)
kin[i_] := (alphas[[i]]/2) Sum[
  ginv[[m,n]] D[fields[[i]], coords[[m]]] D[fields[[i]], coords[[n]]],
  {m,1,n},{n,1,n}
];
Lcov = Sqrt[-gdet] (Sum[kin[i], {i,1,5}] - V5);

(* covariant scalar EL:
   (1/Sqrt[-g]) D_mu(Sqrt[-g] g^{mu nu} D_nu phi_i) + dV/dphi_i = 0 *)
eulerCov[i_] := FullSimplify[
  (1/Sqrt[-gdet]) Sum[
     D[Sqrt[-gdet] ginv[[m,n]] D[fields[[i]], coords[[n]]], coords[[m]]],
     {m,1,n},{n,1,n}
  ] + D[V5, fields[[i]]]
];

(* local eikonal / high-frequency replacement:
   D_mu(g^{mu nu} D_nu phi) -> -g^{mu nu} k_mu k_nu phi
   so the local spectrum is K5(qLocal) with qLocal = g^{mu nu} k_mu k_nu. *)
kvec = {\[Omega]/c, kx, ky, kz};
qLocal = Sum[ginv[[m,n]] kvec[[m]] kvec[[n]], {m,1,n},{n,1,n}];

Print["NB7 local eikonal q = g^mu nu k_mu k_nu = ", qLocal];
Print["NB7 flat-space recovery: g = diag(1,-1,-1,-1) gives q = w^2/c^2 - (kx^2+ky^2+kz^2)."];
Print["NB7 local spectrum = K5(q) of NB6 with q replaced by qLocal."];
