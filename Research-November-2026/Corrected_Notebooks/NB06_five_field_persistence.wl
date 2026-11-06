(* ===================================================================== *)
(* OPF Prediction Test 6 -- CORRECTED & COMPLETE                          *)
(* Five-field effective model, persistence functional, readout            *)
(* ===================================================================== *)

ClearAll["Global`*"];
$Assumptions = And[Element[{t,x,y,z,c,\[Alpha]\[Rho],\[Alpha]\[Nu],\[Alpha]a,\[Alpha]R,\[Alpha]\[Psi],
  m\[Rho],m\[Nu],ma,mR,m\[Psi],g1,g2,g3,g4,g5,g6,\[Kappa]p,\[Eta]R},Reals],
  c>0,\[Alpha]\[Rho]>0,\[Alpha]\[Nu]>0,\[Alpha]a>0,\[Alpha]R>0,\[Alpha]\[Psi]>0,
  m\[Rho]>0,m\[Nu]>0,ma>0,mR>0,m\[Psi]>0,\[Kappa]p>0,\[Eta]R>=0];
coords={t,x,y,z}; sc={x,y,z};
box[f_]:=(1/c^2) D[f,{t,2}] - Total[D[f,{#,2}] & /@ sc];
gradSq[f_]:=(1/c^2) D[f,t]^2 - Total[D[f,#]^2 & /@ sc];

ClearAll[\[Rho],\[Nu],a,R,\[Psi]];
\[Rho]f=\[Rho][t,x,y,z]; \[Nu]f=\[Nu][t,x,y,z]; af=a[t,x,y,z];
Rf=R[t,x,y,z]; \[Psi]f=\[Psi][t,x,y,z];
fv={\[Rho]f,\[Nu]f,af,Rf,\[Psi]f};

potential5=
   m\[Rho]^2/2 \[Rho]f^2+
   m\[Nu]^2/2 \[Nu]f^2+
   ma^2/2 af^2+
   mR^2/2 Rf^2+
   m\[Psi]^2/2 \[Psi]f^2-
   g1 \[Rho]f \[Nu]f-
   g2 \[Rho]f af-
   g3 \[Nu]f af-
   g4 \[Psi]f (\[Rho]f-\[Nu]f)-
   g5 \[Psi]f af-
   g6 \[Psi]f Rf;

lagrangian5=
   \[Alpha]\[Rho]/2 gradSq[\[Rho]f]+
   \[Alpha]\[Nu]/2 gradSq[\[Nu]f]+
   \[Alpha]a/2 gradSq[af]+
   \[Alpha]R/2 gradSq[Rf]+
   \[Alpha]\[Psi]/2 gradSq[\[Psi]f]-
   potential5;

(* ---- Euler-Lagrange (exact) ------------------------------------------ *)
eulerOp[lag_,f_]:=D[lag,f]-Total[D[D[lag,D[f,#]],#]& /@ coords];
e5 = FullSimplify[eulerOp[lagrangian5,#]& /@ fv, Assumptions->$Assumptions];
expected5 = {\[Alpha]\[Rho] box[\[Rho]f]+m\[Rho]^2 \[Rho]f-g1 \[Nu]f-g2 af-g4 \[Psi]f,
  \[Alpha]\[Nu] box[\[Nu]f]+m\[Nu]^2 \[Nu]f-g1 \[Rho]f-g3 af+g4 \[Psi]f,
  \[Alpha]a box[af]+ma^2 af-g2 \[Rho]f-g3 \[Nu]f-g5 \[Psi]f,
  \[Alpha]R box[Rf]+mR^2 Rf-g6 \[Psi]f,
  \[Alpha]\[Psi] box[\[Psi]f]+m\[Psi]^2 \[Psi]f-g4 (\[Rho]f-\[Nu]f)-g5 af-g6 Rf};
Print["[6] EL exact: ", FullSimplify[e5+expected5, Assumptions->$Assumptions]==={0,0,0,0,0}];

(* ---- dispersion (exact factorization, symmetric sector) --------------- *)
K5[q_]:={{m\[Rho]^2-\[Alpha]\[Rho] q,-g1,-g2,0,-g4},{-g1,m\[Nu]^2-\[Alpha]\[Nu] q,-g3,0,g4},
  {-g2,-g3,ma^2-\[Alpha]a q,0,-g5},{0,0,0,mR^2-\[Alpha]R q,-g6},{-g4,g4,-g5,-g6,m\[Psi]^2-\[Alpha]\[Psi] q}};
symRules={\[Alpha]\[Rho]->\[Alpha]0,\[Alpha]\[Nu]->\[Alpha]0,\[Alpha]a->\[Alpha]0,\[Alpha]R->\[Alpha]0,\[Alpha]\[Psi]->\[Alpha]0,
  m\[Rho]->m0,m\[Nu]->m0,ma->m0,mR->m0,m\[Psi]->m0,g1->g,g2->0,g3->0,g4->h,g5->0,g6->s};
detK5sym=FullSimplify[Factor[Det[K5[q]/.symRules]],Assumptions->$Assumptions];
P3=-2 h^2 (m0^2-\[Alpha]0 q)+(g+m0^2-\[Alpha]0 q)(m0^2-s-\[Alpha]0 q)(m0^2+s-\[Alpha]0 q);
factorOK=FullSimplify[detK5sym-(m0^2-\[Alpha]0 q)(m0^2-g-\[Alpha]0 q) P3, Assumptions->$Assumptions]===0;
Print["[6] det K5(q) = ", detK5sym];
Print["[6] dispersion factorization exact: ", factorOK];

(* ---- persistence functional and optimized realized field -------------- *)
persistenceDensity=(\[Kappa]p/2)(\[Psi]f-(\[Rho]f-\[Nu]f+af))^2+(\[Eta]R/2) Rf^2;
psiStar=FullSimplify[Solve[D[persistenceDensity,\[Psi]f]==0,\[Psi]f],Assumptions->$Assumptions];
Print["[6] persistence-optimal psi = ", psiStar, "  (exact: ", psiStar==={{\[Psi]f->\[Rho]f-\[Nu]f+af}}, ")"];

(* ---- readout operator ------------------------------------------------- *)
readout=FullSimplify[\[Psi]f/(1+Rf^2) /. psiStar[[1]], Assumptions->$Assumptions];
Print["[6] optimized readout = ", readout];

(* ---- most-stable potential (exact PD conditions) ---------------------- *)
massSym=FullSimplify[(K5[q]/.symRules)/.q->0,Assumptions->$Assumptions];
eigM=FullSimplify[Eigenvalues[massSym],Assumptions->$Assumptions];
pd=FullSimplify[Reduce[And@@Thread[eigM>0],{m0,g,h,s},Reals],Assumptions->$Assumptions];
Print["[6] vacuum mass eigenvalues = ", eigM];
Print["[6] positive-definiteness = ", pd];

Print["[T6-CORRECTED] Ontic dynamics, persistence, and readout are separated; psi_* = rho - nu + a; dispersion factorizes exactly."];
