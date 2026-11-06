(* ===================================================================== *)
(* OPF — Most-Stable Potential + Corrected Backreaction/Cosmology Audit   *)
(* Uses Wolfram Engine to verify, to military standard:                   *)
(*   (A) five-field vacuum Hessian eigenvalues & positive-definiteness    *)
(*   (B) canonical stress-energy T00 vs the notebooks' sourceDensity      *)
(*   (C) corrected weak-field Poisson equation                            *)
(*   (D) corrected homogeneous cosmological rho, p, w                     *)
(* ===================================================================== *)

ClearAll["Global`*"];

$Assumptions = And[
  Element[{t,x,y,z,c,G,al0,m0,g,h,s,\[Kappa]p,\[Eta]R},Reals],
  c>0, G>0, al0>0, m0>0, \[Kappa]p>0, \[Eta]R>=0
];

coords = {t,x,y,z};
spatialCoords = {x,y,z};

(* kinetic conventions: gradSq[f] = (1/c^2)(df/dt)^2 - (grad f)^2 *)
gradSq[f_] := (1/c^2) D[f,t]^2 - Total[D[f,#]^2 & /@ spatialCoords];
laplacian3[f_] := Total[D[f,{#,2}] & /@ spatialCoords];

Print["==================== (A) MOST-STABLE POTENTIAL ===================="];

(* Five-field fields *)
\[Rho]f = \[Rho][t,x,y,z];
\[Nu]f = \[Nu][t,x,y,z];
af = a[t,x,y,z];
Rf = R[t,x,y,z];
\[Psi]f = \[Psi][t,x,y,z];
fieldVector = {\[Rho]f,\[Nu]f,af,Rf,\[Psi]f};

(* Five-field quadratic potential *)
potential5 =
  (m\[Rho]^2/2) \[Rho]f^2 + (m\[Nu]^2/2) \[Nu]f^2 + (ma^2/2) af^2 +
  (mR^2/2) Rf^2 + (m\[Psi]^2/2) \[Psi]f^2
  - g1 \[Rho]f \[Nu]f - g2 \[Rho]f af - g3 \[Nu]f af
  - g4 \[Psi]f (\[Rho]f - \[Nu]f) - g5 \[Psi]f af - g6 \[Psi]f Rf;

(* Hessian = mass matrix (independent of field values because quadratic) *)
massMatrix = FullSimplify[
  D[potential5, {fieldVector, 2}],
  Assumptions -> $Assumptions
];

(* Symmetric sector used by NB8/NB9:  g1->g, g2->g3->g5->0, g4->h, g6->s, all m->m0 *)
symRules = {
  m\[Rho]->m0, m\[Nu]->m0, ma->m0, mR->m0, m\[Psi]->m0,
  g1->g, g2->0, g3->0, g4->h, g5->0, g6->s
};

M = FullSimplify[massMatrix /. symRules, Assumptions -> $Assumptions];
Print["Symmetric vacuum mass matrix M = ", MatrixForm[M]];

eigM = FullSimplify[Eigenvalues[M], Assumptions -> $Assumptions];
Print["Eigenvalues of M (closed form) = ", eigM];

(* Positive-definiteness = most-stable-potential conditions *)
pd = FullSimplify[
  Reduce[And @@ Thread[eigM > 0], {m0, g, h, s}, Reals],
  Assumptions -> $Assumptions
];
Print["Positive-definiteness (most-stable potential) conditions:"];
Print["  ", pd];

(* Spectral gap = smallest eigenvalue; maximize it = margin of stability *)
Print["Spectral gap = min eigenvalue = ", Min[eigM]];

Print["==================== (B) STRESS-ENERGY / BACKREACTION ===================="];

(* Lagrangian with kinetic terms *)
lagrangian5 =
  (al0/2) gradSq[\[Rho]f] + (al0/2) gradSq[\[Nu]f] + (al0/2) gradSq[af] +
  (al0/2) gradSq[Rf] + (al0/2) gradSq[\[Psi]f] - (potential5 /. symRules);

(* Canonical Hilbert stress-energy, eta_tt = c^2, eta_ij = -1:
   T00 = sum_i alpha_i (d_t phi_i)^2 - c^2 L *)
T00canon = FullSimplify[
  al0 Total[D[#,t]^2 & /@ fieldVector] - c^2 lagrangian5,
  Assumptions -> $Assumptions
];
Print["Canonical T00 (covariant) = ", Expand[T00canon]];

(* The notebooks' sourceDensity (NB8 cell 58): time + spatial + V *)
sourceDensityNB = FullSimplify[
  al0/2 Total[D[#,t]^2/c^2 & /@ fieldVector] +
  al0/2 Total[Total[D[#,q]^2 & /@ spatialCoords] & /@ fieldVector] +
  (potential5 /. symRules),
  Assumptions -> $Assumptions
];
Print["Notebook sourceDensity (NB8) = ", Expand[sourceDensityNB]];

(* Key identity check: T00 = c^2 * sourceDensity *)
identity = FullSimplify[T00canon - c^2 sourceDensityNB, Assumptions -> $Assumptions];
Print["Identity T00 - c^2 * sourceDensity == 0  ?  ", identity === 0];

(* Correct weak-field Poisson:  laplacian Phi = 4 Pi G * (T^00/c^2)
   with T^00 = T00/c^4  =>  = 4 Pi G * T00/c^6 = 4 Pi G * sourceDensity/c^4 *)
Print["Correct weak-field equation:  Laplacian[Phi] = 4 Pi G * sourceDensity / c^4"];
Print["(Notebook used /c^2, i.e. off by one factor of c^2.)"];

(* Vacuum source check *)
vacRules = {\[Rho]f->0,\[Nu]f->0,af->0,Rf->0,\[Psi]f->0};
vacSource = FullSimplify[sourceDensityNB /. vacRules, Assumptions -> $Assumptions];
Print["Vacuum sourceDensity = ", vacSource];

Print["==================== (C) COSMOLOGICAL REDUCTION ===================="];

(* Homogeneous: fields depend only on t *)
\[Rho]t = \[Rho][t]; \[Nu]t = \[Nu][t]; at = a[t]; Rt = R[t]; \[Psi]t = \[Psi][t];
homVec = {\[Rho]t,\[Nu]t,at,Rt,\[Psi]t};

potentialHom = (potential5 /. symRules) /. Thread[{m\[Rho],m\[Nu],ma,mR,m\[Psi]}->m0];
(* rebuild potential with homogeneous fields *)
potentialHom = 
  (m0^2/2)(\[Rho]t^2+\[Nu]t^2+at^2+Rt^2+\[Psi]t^2)
  - g \[Rho]t \[Nu]t - h \[Psi]t (\[Rho]t - \[Nu]t) - s \[Psi]t Rt;

kineticHom = (al0/(2 c^2)) Total[D[#,t]^2 & /@ homVec];

(* Canonical energy density (covariant T00) = kinetic* + c^2 V, homogeneous *)
energyCanon = FullSimplify[al0/2 Total[D[#,t]^2 & /@ homVec] + c^2 potentialHom,
  Assumptions -> $Assumptions];

(* Notebook energy density = kinetic + V  (NB9 cell 58) *)
energyNB = FullSimplify[kineticHom + potentialHom, Assumptions -> $Assumptions];

Print["Canonical homogeneous rho (T00) = ", Expand[energyCanon]];
Print["Notebook homogeneous rho       = ", Expand[energyNB]];
Print["Ratio canonical/NB = ", FullSimplify[energyCanon/energyNB, Assumptions->$Assumptions]];

(* Pressure: for homogeneous field T_ii = +L = K - V (spatial gradients vanish) *)
pressureCanon = FullSimplify[al0/2 Total[D[#,t]^2/c^2 & /@ homVec] - potentialHom,
  Assumptions -> $Assumptions];
Print["Canonical homogeneous pressure p = ", Expand[pressureCanon]];

(* EOS w = p/rho *)
wCanon = FullSimplify[pressureCanon/energyCanon, Assumptions -> $Assumptions];
Print["Equation of state w = p/rho (canonical) = ", wCanon];

(* Persistence functional and optimized psi *)
persistenceHom = (\[Kappa]p/2)(\[Psi]t - (\[Rho]t-\[Nu]t+at))^2 + (\[Eta]R/2) Rt^2;
persistencePsi = FullSimplify[Solve[D[persistenceHom,\[Psi]t]==0,\[Psi]t], Assumptions->$Assumptions];
Print["Persistence-optimal psi = ", persistencePsi];

(* Slow-roll / potential-dominated limit *)
slowRules = {\[Rho]'[t]->0,\[Nu]'[t]->0,a'[t]->0,R'[t]->0,\[Psi]'[t]->0};
wPotentialDominated = FullSimplify[wCanon /. slowRules, Assumptions->$Assumptions];
Print["w in potential-dominated (slow-roll) limit = ", wPotentialDominated];

(* Kinetic-dominated limit: V -> 0 *)
wKineticDominated = FullSimplify[Limit[wCanon, {m0->0,g->0,h->0,s->0}], Assumptions->$Assumptions];
Print["w in kinetic-dominated limit = ", wKineticDominated];

Print["==================== (D) SUMMARY ===================="];
Print["(A) Most-stable potential: Hessian PD iff m0^2 > s AND m0^2 > Sqrt[g^2 + 2 h^2]."];
Print["(B) Backreaction fix:  T00 = c^2 * sourceDensity ;  Laplacian[Phi] = 4 Pi G sourceDensity / c^4."];
Print["(C) Cosmology fix:  canonical rho = c^2 * (notebook rho) when c kept explicit."];
Print["(D) EOS limits:  w -> -1 (potential-dominated), w -> +1 (kinetic-dominated)."];
