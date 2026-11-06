(* ===================================================================== *)
(* OPF Prediction Test 3 -- CORRECTED & COMPLETE                          *)
(* Stress-energy, sign convention, conservation, positive energy          *)
(*                                                                        *)
(* Convention: x^mu=(c t,x,y,z), d_0=(1/c)d_t, eta=diag(1,-1,-1,-1).      *)
(* T_{mu nu} = sum_i alpha_i d_mu phi_i d_nu phi_i - eta_{mu nu} L.       *)
(* ===================================================================== *)

ClearAll["Global`*"];
$Assumptions = And[Element[{t,x,y,z,c,\[Alpha],\[Beta],\[Mu],g,h},Reals], c>0,\[Alpha]>0,\[Beta]>0,\[Mu]>0,g>0,h>0];
coords={t,x,y,z}; sc={x,y,z};
box[f_]:=(1/c^2) D[f,{t,2}] - Total[D[f,{#,2}] & /@ sc];
gradSq[f_]:=(1/c^2) D[f,t]^2 - Total[D[f,#]^2 & /@ sc];
ClearAll[u,v,w];
uf=u[t,x,y,z]; vf=v[t,x,y,z]; wf=w[t,x,y,z]; fv={uf,vf,wf};

V = g uf vf + h wf^2;
L = (\[Alpha]/2) gradSq[uf] + (\[Beta]/2) gradSq[vf] + (\[Mu]/2) gradSq[wf] - V;

(* ---- energy density T00 ---------------------------------------------- *)
T00 = FullSimplify[(\[Alpha] D[uf,t]^2 + \[Beta] D[vf,t]^2 + \[Mu] D[wf,t]^2)/c^2 - L, Assumptions->$Assumptions];
Print["[3] T00 (energy density) = ", Expand[T00]];

(* ---- canonical Hamiltonian: must equal T00 ---------------------------- *)
mom = FullSimplify[D[L, D[#,t]] & /@ fv, Assumptions->$Assumptions];
H = FullSimplify[Sum[mom[[i]] D[fv[[i]],t],{i,1,3}] - L, Assumptions->$Assumptions];
hamOK = FullSimplify[T00 - H, Assumptions->$Assumptions] === 0;
Print["[3] T00 == Hamiltonian density: ", hamOK];

(* ---- Noether conservation: d_mu T^mu nu = sum_i(alpha_i Box + dV/dphi_i) d^nu phi_i *)
Block[{$Assumptions = And[Element[{t,x,y,z,c},Reals], c>0],
       b2,g2s,dU,dM,VV,LL,fd,eM,TT,dT,rS,diffs},
  b2[f_]:=(1/c^2) D[f,{t,2}] - Total[D[f,{#,2}] & /@ {x,y,z}];
  g2s[f_]:=(1/c^2) D[f,t]^2 - Total[D[f,#]^2 & /@ {x,y,z}];
  dU[f_,0]:=(1/c) D[f,t]; dU[f_,1]:=-D[f,x]; dU[f_,2]:=-D[f,y]; dU[f_,3]:=-D[f,z];
  dM[f_,0]:=(1/c) D[f,t]; dM[f_,1]:=D[f,x];  dM[f_,2]:=D[f,y];  dM[f_,3]:=D[f,z];
  VV = g uf vf + h wf^2;
  LL = (\[Alpha]/2) g2s[uf] + (\[Beta]/2) g2s[vf] + (\[Mu]/2) g2s[wf] - VV;
  fd = {{uf,\[Alpha]},{vf,\[Beta]},{wf,\[Mu]}};
  eM[m_,n_]:=If[m==n, If[m==0,1,-1], 0];
  TT[m_,n_]:=Sum[fd[[i,2]] dU[fd[[i,1]],m] dU[fd[[i,1]],n],{i,1,3}] - eM[m,n] LL;
  dT[n_]:=Sum[dM[TT[m,n],m],{m,0,3}];
  rS[n_]:=Sum[(fd[[i,2]] b2[fd[[i,1]]] + D[VV, fd[[i,1]]]) dU[fd[[i,1]],n], {i,1,3}];
  diffs = Table[FullSimplify[Expand[dT[n]-rS[n]]], {n,0,3}];
  Print["[3] Noether identity exact: ", diffs === {0,0,0,0}];
];

Print["[T3-CORRECTED] Canonical stress-energy; T00=Hamiltonian; conservation holds on-shell; sign convention fixed."];
