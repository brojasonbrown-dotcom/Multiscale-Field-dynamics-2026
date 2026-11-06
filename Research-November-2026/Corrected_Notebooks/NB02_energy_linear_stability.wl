(* ===================================================================== *)
(* OPF Prediction Test 2 -- CORRECTED & COMPLETE                          *)
(* Energy functional and linear stability                                 *)
(* ===================================================================== *)

ClearAll["Global`*"];
$Assumptions = And[Element[{t,x,y,z,c,\[Alpha],\[Beta],\[Mu],g,h},Reals],
  c>0,\[Alpha]>0,\[Beta]>0,\[Mu]>0,g>0,h>0];
coords={t,x,y,z}; sc={x,y,z};
gradSq[f_]:=(1/c^2) D[f,t]^2 - Total[D[f,#]^2 & /@ sc];
ClearAll[u,v,w];
uf=u[t,x,y,z]; vf=v[t,x,y,z]; wf=w[t,x,y,z]; fv={uf,vf,wf};

V0 = g uf vf + h wf^2;
L0 = (\[Alpha]/2) gradSq[uf] + (\[Beta]/2) gradSq[vf] + (\[Mu]/2) gradSq[wf] - V0;

(* ---- canonical momenta and Hamiltonian density ------------------------ *)
mom = FullSimplify[D[L0, D[#,t]] & /@ fv, Assumptions->$Assumptions];
H0 = FullSimplify[Sum[mom[[i]] D[fv[[i]],t],{i,1,3}] - L0, Assumptions->$Assumptions];
H0exp = Expand[H0];

(* energy density T00 = sum alpha_i (d_t phi)^2/c^2 - L  (must equal H0) *)
T00 = FullSimplify[(\[Alpha] D[uf,t]^2 + \[Beta] D[vf,t]^2 + \[Mu] D[wf,t]^2)/c^2 - L0, Assumptions->$Assumptions];
hamOK = FullSimplify[T00 - H0, Assumptions->$Assumptions] === 0;
Print["[2] T00 == Hamiltonian density: ", hamOK];

(* ---- vacuum Hessian (indefinite -> instability) ---------------------- *)
hess = FullSimplify[D[V0, {fv,2}], Assumptions->$Assumptions];
Print["[2] Vacuum Hessian = ", MatrixForm[hess]];
eig = FullSimplify[Eigenvalues[hess], Assumptions->$Assumptions];
Print["[2] Hessian eigenvalues = ", eig];
pdQ = FullSimplify[Reduce[And @@ Thread[eig>0],{g,h},Reals], Assumptions->$Assumptions];
Print["[2] Positive-definite? ", pdQ, "  (False -> bare vacuum unstable)"];

(* ---- linearized stiffness matrix and its spectrum --------------------- *)
K2[q_] := {{-\[Alpha] q, g, 0}, {g, -\[Beta] q, 0}, {0, 0, -\[Mu] q + 2 h}};
detK2 = FullSimplify[Factor[Det[K2[q]]], Assumptions->$Assumptions];
qroots = FullSimplify[Solve[detK2==0, q], Assumptions->$Assumptions];
kCrit = FullSimplify[(g/Sqrt[\[Alpha] \[Beta]])^(1/2), Assumptions->$Assumptions];
Print["[2] det K2(q) = ", detK2];
Print["[2] q-roots = ", qroots];
Print["[2] Instability threshold k_crit = ", kCrit];

Print["[T2-CORRECTED] Energy is canonical; instability is diagnosed by the indefinite vacuum Hessian, not intuition."];
