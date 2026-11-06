(* ===================================================================== *)
(* A2 -- BARE 3-FIELD MODEL: INDEFINITE HESSIAN -> INSTABILITY            *)
(* Prediction: the unstabilized reduced sector is a saddle at the trivial *)
(* vacuum, and its negative mode gives an imaginary frequency below a     *)
(* critical wavenumber -- the precise origin of the need to stabilize.    *)
(* ===================================================================== *)

ClearAll["Global`*"];
$Assumptions = And[Element[{t,x,y,z,c,g,h,\[Alpha],\[Beta],\[Mu],k,\[Omega]},Reals],
  c>0,g>0,h>0,\[Alpha]>0,\[Beta]>0,\[Mu]>0,k>=0];

coords={t,x,y,z}; sc={x,y,z};
box[f_]:=(1/c^2) D[f,{t,2}] - Total[D[f,{#,2}] & /@ sc];
gradSq[f_]:=(1/c^2) D[f,t]^2 - Total[D[f,#]^2 & /@ sc];

(* ---- bare 3-field sector: fields (u,v,w) ----------------------------- *)
ClearAll[u,v,w];
uf=u[t,x,y,z]; vf=v[t,x,y,z]; wf=w[t,x,y,z]; fv={uf,vf,wf};

V0 = g uf vf + h wf^2;
L0 = (\[Alpha]/2) gradSq[uf] + (\[Beta]/2) gradSq[vf] + (\[Mu]/2) gradSq[wf] - V0;

(* ---- CROSS-CHECK 1: Euler-Lagrange equations ------------------------- *)
eulerOp[lag_,f_]:=D[lag,f]-Total[D[D[lag,D[f,#]],#]& /@ coords];
e0 = FullSimplify[eulerOp[L0,#]& /@ fv, Assumptions->$Assumptions];
expected0 = {\[Alpha] box[uf]+g vf, \[Beta] box[vf]+g uf, \[Mu] box[wf]+2 h wf};
elOK = FullSimplify[e0+expected0, Assumptions->$Assumptions] === {0,0,0};
Print["[A2] EL equations exact: ", elOK];

(* ---- CROSS-CHECK 2: vacuum Hessian is indefinite --------------------- *)
hess0 = FullSimplify[D[V0, {fv,2}], Assumptions->$Assumptions];
eigH = FullSimplify[Eigenvalues[hess0], Assumptions->$Assumptions];
indef = FullSimplify[Min[eigH] < 0, Assumptions->$Assumptions];
Print["[A2] bare vacuum Hessian = ", MatrixForm[hess0]];
Print["[A2] Hessian eigenvalues = ", eigH];
Print["[A2] has a negative eigenvalue (indefinite/unstable): ", indef];

(* ---- CROSS-CHECK 3: dispersion relation and instability threshold ---- *)
(* stiffness matrix: K(q) = diag(-alpha q,-beta q,-mu q) + Hessian        *)
K0[q_] := {{-\[Alpha] q, g, 0}, {g, -\[Beta] q, 0}, {0, 0, -\[Mu] q + 2 h}};
detK0 = FullSimplify[Factor[Det[K0[q]]], Assumptions->$Assumptions];
expectedDet = (-\[Mu] q + 2 h) (\[Alpha] \[Beta] q^2 - g^2);
detOK = FullSimplify[detK0 - expectedDet, Assumptions->$Assumptions] === 0;
qroots = FullSimplify[Solve[detK0==0, q], Assumptions->$Assumptions];
Print["[A2] det K(q) = ", detK0, "  (factorized exact: ", detOK, ")"];
Print["[A2] q-roots = ", qroots];

(* negative q-root -> imaginary omega for k^2 < g/Sqrt[alpha beta] *)
kCrit = FullSimplify[(g/Sqrt[\[Alpha] \[Beta]])^(1/2), Assumptions->$Assumptions];
negativeRoot = MemberQ[qroots, {q -> -g/Sqrt[\[Alpha] \[Beta]]}];
Print["[A2] negative q-root present: ", negativeRoot];
Print["[A2] instability threshold k_crit = ", kCrit];

(* ---- CROSS-CHECK 4: numerical ---------------------------------------- *)
params = {\[Alpha]->1,\[Beta]->1,\[Mu]->1,g->1,h->1};
hessNum = hess0 /. params;
eigNum = Eigenvalues[hessNum];
Print["[A2] numerical (alpha=beta=mu=g=h=1): Hessian eigenvalues = ", eigNum, "  (has negative: ", Min[eigNum] < 0, ")"];

Print["[A2-COMPLETE] The bare vacuum is a saddle; the negative mode is the instability that the positive-definite redesign (B1/S04) removes."];
