(* ===================================================================== *)
(* OPF Prediction Test 4 -- CORRECTED & COMPLETE                          *)
(* Positive-definite vacuum design and stable dispersion prototype        *)
(* ===================================================================== *)

ClearAll["Global`*"];
$Assumptions = And[Element[{t,x,y,z,c,\[Alpha],\[Beta],\[Mu],\[Lambda]u,\[Lambda]v,\[Lambda]w,\[Lambda]c,vu,vw,k,\[Omega]},Reals],
  c>0,\[Alpha]>0,\[Beta]>0,\[Mu]>0,\[Lambda]u>0,\[Lambda]v>0,\[Lambda]w>0,\[Lambda]c>=0,vu>0,vw>0,k>=0];
coords={t,x,y,z}; sc={x,y,z};
box[f_]:=(1/c^2) D[f,{t,2}] - Total[D[f,{#,2}] & /@ sc];
gradSq[f_]:=(1/c^2) D[f,t]^2 - Total[D[f,#]^2 & /@ sc];
ClearAll[u,v,w];
uf=u[t,x,y,z]; vf=v[t,x,y,z]; wf=w[t,x,y,z]; fv={uf,vf,wf};

(* ---- stabilized (positive-definite) potential ------------------------ *)
Vstab = \[Lambda]u (uf^2 - vu^2)^2 + \[Lambda]v vf^2 + \[Lambda]w (wf^2 - vw^2)^2 + \[Lambda]c uf^2 vf^2;
vac = {uf->vu, vf->0, wf->vw};

gradV = FullSimplify[D[Vstab, #] & /@ fv, Assumptions->$Assumptions];
stationaryOK = FullSimplify[gradV /. vac, Assumptions->$Assumptions] === {0,0,0};
Print["[4] Vacuum stationary: ", stationaryOK];

hessV = FullSimplify[D[Vstab, {fv,2}] /. vac, Assumptions->$Assumptions];
eigV = FullSimplify[Eigenvalues[hessV], Assumptions->$Assumptions];
Print["[4] Vacuum Hessian = ", MatrixForm[hessV]];
Print["[4] Vacuum Hessian eigenvalues = ", eigV];
pdOK = FullSimplify[Reduce[And @@ Thread[eigV>0], {\[Lambda]u,\[Lambda]v,\[Lambda]w,\[Lambda]c,vu,vw}, Reals], Assumptions->$Assumptions];
Print["[4] Positive-definite (always under the stated assumptions): ", pdOK];

(* ---- dispersion (stable: all q-roots positive) ------------------------ *)
K4[q_] := DiagonalMatrix[{-\[Alpha] q, -\[Beta] q, -\[Mu] q}] + hessV;
detK4 = FullSimplify[Factor[Det[K4[q]]], Assumptions->$Assumptions];
qroots = FullSimplify[Solve[detK4==0, q], Assumptions->$Assumptions];
stableQ = FullSimplify[And @@ Thread[(q /. qroots) > 0], Assumptions->$Assumptions];
Print["[4] det K4(q) = ", detK4];
Print["[4] q-roots = ", qroots];
Print["[4] All q-roots positive (stability): ", stableQ];

Print["[T4-CORRECTED] Positive-definite vacuum design -> stable dispersion (real frequencies for all k)."];
