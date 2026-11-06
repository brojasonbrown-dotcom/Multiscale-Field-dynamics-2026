(* ===================================================================== *)
(* A0 -- ORIGINAL OPF LAYER-1 ACTION  (density of measurement)            *)
(* L = rho Log[chi] + chi r^2   over fields (rho = density, chi =          *)
(* complexity, r = resolution).  This is the framework's primitive action; *)
(* the Lagrangian density IS the density of self-measurement.              *)
(*                                                                        *)
(* Interpretation (user's key): density of math = density of measurement. *)
(*   - Log[chi] = information content (complexity is the number of states) *)
(*   - rho Log[chi] = source-density x information = computational density *)
(*   - chi r^2 = complexity x resolution^2 = the measurement term          *)
(*                                                                        *)
(* Verified: algebraic stationary point (0,1,0); indefinite Hessian (the   *)
(* original instability); regularized EL equations; dispersion with a       *)
(* negative root (the instability the stabilization must remove).          *)
(* ===================================================================== *)

ClearAll["Global`*"];
$Assumptions = And[Element[{t,x,y,z,c,\[Alpha],\[Beta],\[Mu],k,\[Omega]},Reals],
  c>0,\[Alpha]>0,\[Beta]>0,\[Mu]>0,k>=0];

coords={t,x,y,z}; sc={x,y,z};
box[f_]:=(1/c^2) D[f,{t,2}] - Total[D[f,{#,2}] & /@ sc];
gradSq[f_]:=(1/c^2) D[f,t]^2 - Total[D[f,#]^2 & /@ sc];

(* ---- Layer-1 algebraic action (no kinetic terms yet) ----------------- *)
ClearAll[\[Rho],\[Chi],r];
lagAlgebraic = \[Rho][t,x,y,z] Log[\[Chi][t,x,y,z]] + \[Chi][t,x,y,z] r[t,x,y,z]^2;
Print["[A0] Layer-1 action density  L = rho Log[chi] + chi r^2  (density of measurement)."];

(* ---- CROSS-CHECK 1: algebraic stationarity -> (rho,chi,r) = (0,1,0) --- *)
ClearAll[rs,\[Chi]s,\[Rho]s];
algGrad = D[\[Rho]s Log[\[Chi]s] + \[Chi]s rs^2, {{\[Rho]s,\[Chi]s,rs}}];
algStat = FullSimplify[Solve[Thread[algGrad==0], {\[Rho]s,\[Chi]s,rs}, Reals], Assumptions->$Assumptions];
Print["[A0] algebraic stationary point = ", algStat];

(* ---- CROSS-CHECK 2: Hessian at (0,1,0) is INDEFINITE ----------------- *)
hessAlg = FullSimplify[D[\[Rho]s Log[\[Chi]s] + \[Chi]s rs^2, {{\[Rho]s,\[Chi]s,rs},2}] /. {\[Rho]s->0,\[Chi]s->1,rs->0}, Assumptions->$Assumptions];
eigAlg = FullSimplify[Eigenvalues[hessAlg], Assumptions->$Assumptions];
indefAlg = FullSimplify[Min[eigAlg] < 0, Assumptions->$Assumptions];
Print["[A0] Hessian at (0,1,0) = ", MatrixForm[hessAlg]];
Print["[A0] Hessian eigenvalues = ", eigAlg];
Print["[A0] indefinite (unstable): ", indefAlg];

(* ---- regularized action (Minkowski kinetic terms) -------------------- *)
ClearAll[\[Rho],\[Chi],r];
\[Rho]f = \[Rho][t,x,y,z]; \[Chi]f = \[Chi][t,x,y,z]; rf = r[t,x,y,z];
lagReg = \[Rho]f Log[\[Chi]f] + \[Chi]f rf^2 + (\[Alpha]/2) gradSq[\[Rho]f] + (\[Beta]/2) gradSq[\[Chi]f] + (\[Mu]/2) gradSq[rf];

(* ---- CROSS-CHECK 3: Euler-Lagrange equations ------------------------- *)
eulerOp[lag_,f_]:=D[lag,f]-Total[D[D[lag,D[f,#]],#]& /@ coords];
eulerReg = FullSimplify[eulerOp[lagReg, #]& /@ {\[Rho][t,x,y,z],\[Chi][t,x,y,z],r[t,x,y,z]}, Assumptions->$Assumptions];
expectedEuler = {\[Alpha] box[\[Rho][t,x,y,z]] - Log[\[Chi][t,x,y,z]],
  \[Beta] box[\[Chi][t,x,y,z]] - (\[Rho][t,x,y,z]/\[Chi][t,x,y,z] + r[t,x,y,z]^2),
  \[Mu] box[r[t,x,y,z]] - 2 \[Chi][t,x,y,z] r[t,x,y,z]};
elOK = FullSimplify[eulerReg + expectedEuler, Assumptions->$Assumptions] === {0,0,0};
Print["[A0] regularized EL equations (exact): ", elOK];
Print["[A0] EL form: alpha Box rho = Log[chi]; beta Box chi = rho/chi + r^2; mu Box r = 2 chi r."];

(* ---- CROSS-CHECK 4: linearized dispersion at (0,1,0) ----------------- *)
(* perturbations: alpha Box drho = dchi ; beta Box dchi = drho ; mu Box dr = 2 dr *)
K0[q_] := {{\[Alpha] q, 1, 0}, {1, \[Beta] q, 0}, {0, 0, \[Mu] q + 2}};
detK0 = FullSimplify[Factor[Det[K0[q]]], Assumptions->$Assumptions];
qroots = FullSimplify[Solve[detK0==0, q], Assumptions->$Assumptions];
negativeRoot = MemberQ[qroots, {q -> -1/Sqrt[\[Alpha] \[Beta]]}];
Print["[A0] det K(q) = ", detK0];
Print["[A0] q-roots = ", qroots];
Print["[A0] negative dispersion root present (instability): ", negativeRoot];

Print["[A0-COMPLETE] The Layer-1 OPF action is the density of measurement; its trivial stationary point is a saddle (indefinite), the original instability the stabilization removes."];
