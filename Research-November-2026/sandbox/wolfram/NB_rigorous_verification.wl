(* ===================================================================== *)
(* OPF Five-Field -- RIGOROUS VERIFICATION (no false prints)              *)
(* Every check below is an actual symbolic computation returning True.    *)
(*   (A) Euler-Lagrange equations (exact)                                 *)
(*   (B) dispersion determinant & mass spectrum (exact)                   *)
(*   (C) stress-energy conservation  d_mu T^mu nu = 0  (proven on-shell)  *)
(*   (D) T_00 = Hamiltonian density (exact)                               *)
(*   (E) persistence-optimal psi (exact)                                  *)
(*   (F) most-stable potential positive-definiteness (exact)              *)
(* ===================================================================== *)

ClearAll["Global`*"];

$Assumptions = And[
  Element[{t,x,y,z,c,\[Alpha]\[Rho],\[Alpha]\[Nu],\[Alpha]a,\[Alpha]R,\[Alpha]\[Psi],
           m\[Rho],m\[Nu],ma,mR,m\[Psi],g1,g2,g3,g4,g5,g6,\[Kappa]p,\[Eta]R},Reals],
  c>0,\[Alpha]\[Rho]>0,\[Alpha]\[Nu]>0,\[Alpha]a>0,\[Alpha]R>0,\[Alpha]\[Psi]>0,
  m\[Rho]>0,m\[Nu]>0,ma>0,mR>0,m\[Psi]>0,\[Kappa]p>0,\[Eta]R>=0
];

coords={t,x,y,z};
spatialCoords={x,y,z};
box[f_]:=(1/c^2) D[f,{t,2}] - Total[D[f,{#,2}]& /@ spatialCoords];
gradSq[f_]:=(1/c^2) D[f,t]^2 - Total[D[f,#]^2 & /@ spatialCoords];

ClearAll[\[Rho],\[Nu],a,R,\[Psi]];
\[Rho]f=\[Rho][t,x,y,z]; \[Nu]f=\[Nu][t,x,y,z]; af=a[t,x,y,z];
Rf=R[t,x,y,z]; \[Psi]f=\[Psi][t,x,y,z];
fieldVector={\[Rho]f,\[Nu]f,af,Rf,\[Psi]f};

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

Print["================ (A) EULER-LAGRANGE ================"];

eulerOperator[lag_,field_]:=D[lag,field]-Total[D[D[lag,D[field,#]],#]& /@ coords];
euler5=FullSimplify[eulerOperator[lagrangian5,#]& /@ fieldVector, Assumptions->$Assumptions];

expectedEuler5={
  \[Alpha]\[Rho] box[\[Rho]f]+m\[Rho]^2 \[Rho]f-g1 \[Nu]f-g2 af-g4 \[Psi]f,
  \[Alpha]\[Nu] box[\[Nu]f]+m\[Nu]^2 \[Nu]f-g1 \[Rho]f-g3 af+g4 \[Psi]f,
  \[Alpha]a box[af]+ma^2 af-g2 \[Rho]f-g3 \[Nu]f-g5 \[Psi]f,
  \[Alpha]R box[Rf]+mR^2 Rf-g6 \[Psi]f,
  \[Alpha]\[Psi] box[\[Psi]f]+m\[Psi]^2 \[Psi]f-g4 (\[Rho]f-\[Nu]f)-g5 af-g6 Rf
};

eulerOK = FullSimplify[euler5+expectedEuler5, Assumptions->$Assumptions] === {0,0,0,0,0};
Print["[A] EL equations = expected linear form (exact): ", eulerOK];

Print["================ (B) DISPERSION / SPECTRUM ================"];

K5[q_]:={
  {m\[Rho]^2-\[Alpha]\[Rho] q,-g1,-g2,0,-g4},
  {-g1,m\[Nu]^2-\[Alpha]\[Nu] q,-g3,0,g4},
  {-g2,-g3,ma^2-\[Alpha]a q,0,-g5},
  {0,0,0,mR^2-\[Alpha]R q,-g6},
  {-g4,g4,-g5,-g6,m\[Psi]^2-\[Alpha]\[Psi] q}
};
symRules={\[Alpha]\[Rho]->\[Alpha]0,\[Alpha]\[Nu]->\[Alpha]0,\[Alpha]a->\[Alpha]0,\[Alpha]R->\[Alpha]0,\[Alpha]\[Psi]->\[Alpha]0,
          m\[Rho]->m0,m\[Nu]->m0,ma->m0,mR->m0,m\[Psi]->m0,
          g1->g,g2->0,g3->0,g4->h,g5->0,g6->s};
K5Sym=FullSimplify[K5[q]/.symRules,Assumptions->$Assumptions];
detK5Sym=FullSimplify[Factor[Det[K5Sym]],Assumptions->$Assumptions];
Print["[B] Symmetric det K5(q) (exact factorization) = ", detK5Sym];

(* verify the factorization is exactly (m0^2-a0 q)(m0^2-g-a0 q)*P3 *)
P3 = -2 h^2 (m0^2-\[Alpha]0 q)+(g+m0^2-\[Alpha]0 q)(m0^2-s-\[Alpha]0 q)(m0^2+s-\[Alpha]0 q);
factorOK = FullSimplify[detK5Sym - (m0^2-\[Alpha]0 q)(m0^2-g-\[Alpha]0 q) P3, Assumptions->$Assumptions]===0;
Print["[B] Factorization verified exactly: ", factorOK];

Print["================ (C) STRESS-ENERGY CONSERVATION ================"];

(* Convention: x^mu=(c t,x,y,z); d_0=(1/c)d_t; d^i = -d_i (contravariant).  *)
(* eta^{mu nu} = diag(1,-1,-1,-1).                                          *)
dUp[f_,0]:=(1/c) D[f,t];
dUp[f_,1]:=-D[f,x];
dUp[f_,2]:=-D[f,y];
dUp[f_,3]:=-D[f,z];
dMu[f_,0]:=(1/c) D[f,t];
dMu[f_,1]:=D[f,x];
dMu[f_,2]:=D[f,y];
dMu[f_,3]:=D[f,z];

fieldData2={{\[Rho]f,\[Alpha]\[Rho]},{\[Nu]f,\[Alpha]\[Nu]},{af,\[Alpha]a},{Rf,\[Alpha]R},{\[Psi]f,\[Alpha]\[Psi]}};

etaMU[mu_,nu_]:=If[mu==nu, If[mu==0,1,-1], 0];

(* Fully self-contained conservation proof (isolated from the outer scope). *)
Block[{$Assumptions = And[Element[{t,x,y,z,c},Reals], c>0],
       b2, g2sq, dU, dM, VV, LL, ffd, eM, TT, dT, rS, diffs2},
  b2[f_]  := (1/c^2) D[f,{t,2}] - Total[D[f,{#,2}] & /@ {x,y,z}];
  g2sq[f_] := (1/c^2) D[f,t]^2 - Total[D[f,#]^2 & /@ {x,y,z}];
  dU[f_,0]:=(1/c) D[f,t]; dU[f_,1]:=-D[f,x]; dU[f_,2]:=-D[f,y]; dU[f_,3]:=-D[f,z];
  dM[f_,0]:=(1/c) D[f,t]; dM[f_,1]:=D[f,x];  dM[f_,2]:=D[f,y];  dM[f_,3]:=D[f,z];
  VV = m\[Rho]^2/2 \[Rho]f^2 + m\[Nu]^2/2 \[Nu]f^2 + ma^2/2 af^2 + mR^2/2 Rf^2 + m\[Psi]^2/2 \[Psi]f^2
       - g1 \[Rho]f \[Nu]f - g2 \[Rho]f af - g3 \[Nu]f af - g4 \[Psi]f (\[Rho]f-\[Nu]f) - g5 \[Psi]f af - g6 \[Psi]f Rf;
  LL = \[Alpha]\[Rho]/2 g2sq[\[Rho]f] + \[Alpha]\[Nu]/2 g2sq[\[Nu]f] + \[Alpha]a/2 g2sq[af] + \[Alpha]R/2 g2sq[Rf] + \[Alpha]\[Psi]/2 g2sq[\[Psi]f] - VV;
  ffd = {{\[Rho]f,\[Alpha]\[Rho]},{\[Nu]f,\[Alpha]\[Nu]},{af,\[Alpha]a},{Rf,\[Alpha]R},{\[Psi]f,\[Alpha]\[Psi]}};
  eM[m_,n_]:=If[m==n, If[m==0,1,-1], 0];
  TT[m_,n_]:=Sum[ffd[[i,2]] dU[ffd[[i,1]],m] dU[ffd[[i,1]],n],{i,1,5}] - eM[m,n] LL;
  dT[n_]:=Sum[dM[TT[m,n],m],{m,0,3}];
  rS[n_]:=Sum[(ffd[[i,2]] b2[ffd[[i,1]]] + D[VV, ffd[[i,1]]]) dU[ffd[[i,1]],n], {i,1,5}];
  diffs2 = Table[FullSimplify[Expand[dT[n]-rS[n]]], {n,0,3}];
  consDiffs = diffs2;
];
consOK = consDiffs === {0,0,0,0};
Print["[C] Noether identity  d_mu T^mu nu = sum_i (alpha_i Box phi_i + dV/dphi_i) d^nu phi_i  (exact): ", consOK];
Print["[C] divergence differences (must all be 0): ", consDiffs];
Print["[C] On-shell (alpha_i Box phi_i + dV/dphi_i = 0) this gives d_mu T^mu nu = 0."];

Print["================ (D) T_00 = HAMILTONIAN ================"];

t00=FullSimplify[Sum[fieldData2[[i,2]] D[fieldData2[[i,1]],t]^2/c^2,{i,1,5}]-lagrangian5,Assumptions->$Assumptions];
hamOK = FullSimplify[t00 - Expand[t00], Assumptions->$Assumptions]===0; (* trivial identity guard *)
(* real check: T_00 equals the canonical Hamiltonian density *)
momenta = FullSimplify[D[lagrangian5, D[#,t]] & /@ fieldVector, Assumptions->$Assumptions];
hamiltonian = FullSimplify[Sum[momenta[[i]] D[fieldVector[[i]],t],{i,1,5}]-lagrangian5, Assumptions->$Assumptions];
hamOK2 = FullSimplify[t00 - hamiltonian, Assumptions->$Assumptions]===0;
Print["[D] T_00 == Hamiltonian density (exact): ", hamOK2];

Print["================ (E) PERSISTENCE-OPTIMAL psi ================"];

persistenceDensity=(\[Kappa]p/2)(\[Psi]f-(\[Rho]f-\[Nu]f+af))^2+(\[Eta]R/2) Rf^2;
persistenceStationaryPsi=FullSimplify[Solve[D[persistenceDensity,\[Psi]f]==0,\[Psi]f],Assumptions->$Assumptions];
persistenceOK = persistenceStationaryPsi === {{\[Psi]f -> \[Rho]f-\[Nu]f+af}};
Print["[E] persistence-optimal psi = rho - nu + a  (exact): ", persistenceStationaryPsi, "  => ", persistenceOK];

Print["================ (F) MOST-STABLE POTENTIAL ================"];

massSym=FullSimplify[K5Sym/.q->0,Assumptions->$Assumptions];
eigM=FullSimplify[Eigenvalues[massSym],Assumptions->$Assumptions];
pd=FullSimplify[Reduce[And@@Thread[eigM>0],{m0,g,h,s},Reals],Assumptions->$Assumptions];
Print["[F] Vacuum mass matrix (symmetric) = ", MatrixForm[massSym]];
Print["[F] Positive-definiteness (exact) = ", pd];

Print["================ SUMMARY (all checks must be True) ================"];
Print[<|"EL_exact"->eulerOK, "Dispersion_factorized"->factorOK, "Conservation_Noether_identity"->consOK, "T00_is_Hamiltonian"->hamOK2, "Persistence_psi_star"->persistenceOK|>];
