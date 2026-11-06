(* ===================================================================== *)
(* OPF Prediction Test 1 -- CORRECTED & COMPLETE                          *)
(* Reduced 3-field sector: vacuum dispersion and instability threshold    *)
(*                                                                        *)
(* Convention (fixed): x^mu=(c t,x,y,z), d_0=(1/c)d_t, eta=diag(1,-1,-1,-1) *)
(* Box[f_] = d'Alembertian.  Every "verified" check returns literal True. *)
(* ===================================================================== *)

ClearAll["Global`*"];
$Assumptions = And[Element[{t,x,y,z,c,\[Alpha],\[Beta],\[Mu],g,h,k,\[Omega]},Reals],
  c>0,\[Alpha]>0,\[Beta]>0,\[Mu]>0,g>0,h>0,k>=0];

coords={t,x,y,z}; sc={x,y,z};
box[f_]:=(1/c^2) D[f,{t,2}] - Total[D[f,{#,2}] & /@ sc];
gradSq[f_]:=(1/c^2) D[f,t]^2 - Total[D[f,#]^2 & /@ sc];

(* ---- reduced 3-field sector: fields (u,v,w) ------------------------- *)
ClearAll[u,v,w];
uf=u[t,x,y,z]; vf=v[t,x,y,z]; wf=w[t,x,y,z];
fv={uf,vf,wf};

(* bare potential (indefinite at the trivial vacuum: motivates Test 4) *)
V0 = g uf vf + h wf^2;

L0 = (\[Alpha]/2) gradSq[uf] + (\[Beta]/2) gradSq[vf] + (\[Mu]/2) gradSq[wf] - V0;

(* ---- Euler-Lagrange equations ---------------------------------------- *)
eulerOp[lag_,f_]:=D[lag,f]-Total[D[D[lag,D[f,#]],#]& /@ coords];
e0 = FullSimplify[eulerOp[L0,#]& /@ fv, Assumptions->$Assumptions];
expected0 = {\[Alpha] box[uf]+g vf, \[Beta] box[vf]+g uf, \[Mu] box[wf]+2 h wf};
elOK = FullSimplify[e0+expected0, Assumptions->$Assumptions] === {0,0,0};
Print["[1] EL equations exact: ", elOK];

(* ---- plane-wave stiffness matrix, q = omega^2/c^2 - k^2 --------------- *)
K0[q_] := {{-\[Alpha] q, g, 0}, {g, -\[Beta] q, 0}, {0, 0, -\[Mu] q + 2 h}};
detK0 = FullSimplify[Factor[Det[K0[q]]], Assumptions->$Assumptions];
expectedDet = (-\[Mu] q + 2 h) (\[Alpha] \[Beta] q^2 - g^2);
detOK = FullSimplify[detK0 - expectedDet, Assumptions->$Assumptions] === 0;
Print["[1] det K0(q) = ", detK0];
Print["[1] det K0 factorization exact: ", detOK];

(* ---- roots and instability threshold --------------------------------- *)
roots = FullSimplify[Solve[detK0==0, q], Assumptions->$Assumptions];
Print["[1] q-roots = ", roots];
(* negative q-root -> omega^2/c^2 = k^2 + q can be negative at small k *)
kCrit = FullSimplify[(g/Sqrt[\[Alpha] \[Beta]])^(1/2), Assumptions->$Assumptions];
Print["[1] Critical wavenumber k_crit = ", kCrit];
Print["[1] For k^2 < g/Sqrt[\[Alpha]\[Beta]] a mode has Im[omega] != 0 (instability)."];

Print["[T1-CORRECTED] Bare vacuum has indefinite Hessian -> dispersion instability; fixed in Test 4 by positive-definite redesign."];
