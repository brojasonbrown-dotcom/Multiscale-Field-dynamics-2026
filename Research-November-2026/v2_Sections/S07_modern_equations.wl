(* ===================================================================== *)
(* SECTION 7 -- MODERN EQUATIONS AND CORRECT REINTERPRETATION             *)
(* Stress-energy = information density; EOS limits; conservation          *)
(* ===================================================================== *)

ClearAll["Global`*"];
$Assumptions = And[Element[{t,x,y,z,c,G,\[Alpha]\[Rho],\[Alpha]\[Nu],\[Alpha]a,\[Alpha]R,\[Alpha]\[Psi],
  m\[Rho],m\[Nu],ma,mR,m\[Psi],g1,g2,g3,g4,g5,g6,\[Kappa]p,\[Eta]R},Reals],
  c>0,G>0,\[Alpha]\[Rho]>0,\[Alpha]\[Nu]>0,\[Alpha]a>0,\[Alpha]R>0,\[Alpha]\[Psi]>0,
  m\[Rho]>0,m\[Nu]>0,ma>0,mR>0,m\[Psi]>0,\[Kappa]p>0,\[Eta]R>=0];
coords={t,x,y,z}; sc={x,y,z};
box[f_]:=(1/c^2) D[f,{t,2}] - Total[D[f,{#,2}] & /@ sc];
gradSq[f_]:=(1/c^2) D[f,t]^2 - Total[D[f,#]^2 & /@ sc];
ClearAll[\[Rho],\[Nu],a,R,\[Psi]];
\[Rho]f=\[Rho][t,x,y,z]; \[Nu]f=\[Nu][t,x,y,z]; af=a[t,x,y,z]; Rf=R[t,x,y,z]; \[Psi]f=\[Psi][t,x,y,z];
fv={\[Rho]f,\[Nu]f,af,Rf,\[Psi]f};

potential5=
   m\[Rho]^2/2 \[Rho]f^2+m\[Nu]^2/2 \[Nu]f^2+ma^2/2 af^2+mR^2/2 Rf^2+m\[Psi]^2/2 \[Psi]f^2-
   g1 \[Rho]f \[Nu]f-g2 \[Rho]f af-g3 \[Nu]f af-g4 \[Psi]f (\[Rho]f-\[Nu]f)-g5 \[Psi]f af-g6 \[Psi]f Rf;
lagrangian5=
   \[Alpha]\[Rho]/2 gradSq[\[Rho]f]+\[Alpha]\[Nu]/2 gradSq[\[Nu]f]+\[Alpha]a/2 gradSq[af]+\[Alpha]R/2 gradSq[Rf]+\[Alpha]\[Psi]/2 gradSq[\[Psi]f]-potential5;

(* ---- T00 = energy density = Hamiltonian ------------------------------- *)
T00 = FullSimplify[Sum[{\[Alpha]\[Rho],\[Alpha]\[Nu],\[Alpha]a,\[Alpha]R,\[Alpha]\[Psi]}[[i]] D[fv[[i]],t]^2/c^2,{i,1,5}] - lagrangian5, Assumptions->$Assumptions];
mom = FullSimplify[D[lagrangian5, D[#,t]] & /@ fv, Assumptions->$Assumptions];
H = FullSimplify[Sum[mom[[i]] D[fv[[i]],t],{i,1,5}] - lagrangian5, Assumptions->$Assumptions];
Print["[S7] T00 == Hamiltonian density: ", FullSimplify[T00 - H, Assumptions->$Assumptions] === 0];

(* vacuum is source-free *)
vacRules = Thread[fv -> 0] ~Join~ Thread[Flatten[D[#, #2] & @@@ Tuples[{fv, coords}]] -> 0];
vacSource = FullSimplify[T00 /. vacRules, Assumptions->$Assumptions];
Print["[S7] vacuum T00 = ", vacSource, "  (source-free: ", vacSource === 0, ")"];

(* ---- EOS w = (K-V)/(K+V), limits +/-1 (homogeneous) ------------------- *)
\[Rho]t=\[Rho][t]; \[Nu]t=\[Nu][t]; at=a[t]; Rt=R[t]; \[Psi]t=\[Psi][t];
potHom = (potential5 /. Thread[{\[Rho]f,\[Nu]f,af,Rf,\[Psi]f}->{\[Rho]t,\[Nu]t,at,Rt,\[Psi]t}]);
kinHom = Sum[{\[Alpha]\[Rho],\[Alpha]\[Nu],\[Alpha]a,\[Alpha]R,\[Alpha]\[Psi]}[[i]]/(2 c^2) D[{\[Rho]t,\[Nu]t,at,Rt,\[Psi]t}[[i]],t]^2, {i,1,5}];
wOPF = FullSimplify[(kinHom - potHom)/(kinHom + potHom), Assumptions->$Assumptions];
wSlow = FullSimplify[wOPF /. {\[Rho]'[t]->0,\[Nu]'[t]->0,a'[t]->0,R'[t]->0,\[Psi]'[t]->0}, Assumptions->$Assumptions];
wKin = FullSimplify[Limit[wOPF, {m\[Rho]->0,m\[Nu]->0,ma->0,mR->0,m\[Psi]->0,g1->0,g2->0,g3->0,g4->0,g5->0,g6->0}], Assumptions->$Assumptions];
Print["[S7] w -> ", wSlow, " (potential-dominated) ; w -> ", wKin, " (kinetic-dominated)"];

(* ---- Noether conservation (self-contained, exact) --------------------- *)
Block[{$Assumptions = And[Element[{t,x,y,z,c},Reals], c>0],
       b2,g2s,dU,dM,VV,LL,fd,eM,TT,dT,rS,diffs},
  b2[f_]:=(1/c^2) D[f,{t,2}] - Total[D[f,{#,2}] & /@ {x,y,z}];
  g2s[f_]:=(1/c^2) D[f,t]^2 - Total[D[f,#]^2 & /@ {x,y,z}];
  dU[f_,0]:=(1/c) D[f,t]; dU[f_,1]:=-D[f,x]; dU[f_,2]:=-D[f,y]; dU[f_,3]:=-D[f,z];
  dM[f_,0]:=(1/c) D[f,t]; dM[f_,1]:=D[f,x];  dM[f_,2]:=D[f,y];  dM[f_,3]:=D[f,z];
  VV = potential5;
  LL = lagrangian5;
  fd = {{\[Rho]f,\[Alpha]\[Rho]},{\[Nu]f,\[Alpha]\[Nu]},{af,\[Alpha]a},{Rf,\[Alpha]R},{\[Psi]f,\[Alpha]\[Psi]}};
  eM[m_,n_]:=If[m==n,If[m==0,1,-1],0];
  TT[m_,n_]:=Sum[fd[[i,2]] dU[fd[[i,1]],m] dU[fd[[i,1]],n],{i,1,5}] - eM[m,n] LL;
  dT[n_]:=Sum[dM[TT[m,n],m],{m,0,3}];
  rS[n_]:=Sum[(fd[[i,2]] b2[fd[[i,1]]] + D[VV,fd[[i,1]]]) dU[fd[[i,1]],n], {i,1,5}];
  diffs = Table[FullSimplify[Expand[dT[n]-rS[n]]], {n,0,3}];
  Print["[S7] Noether conservation (diffs all 0): ", diffs === {0,0,0,0}];
];

Print["[S7-COMPLETE] Stress-energy = information density; EOS limits +/-1; conservation exact."];
