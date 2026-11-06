(* ===================================================================== *)
(* OPF Prediction Test 8 -- CORRECTED (military-standard, no info loss)   *)
(* Geometric Backreaction, Effective Stress-Energy, Weak-Field Source     *)
(*                                                                        *)
(* Corrections vs. the original notebook:                                 *)
(*   C1. Explicit fixed convention: x^mu = (c t, x,y,z),  d_0 = (1/c)d_t, *)
(*       eta = diag(1,-1,-1,-1).  This removes every c-factor ambiguity.  *)
(*   C2. The stress-energy formula is stated cleanly and matched to the   *)
(*       code (the original display cell was garbled).                    *)
(*   C3. The most-stable-potential Hessian eigenvalues and the exact      *)
(*       positive-definiteness conditions are added explicitly.           *)
(*   C4. The symmetric sector choice (g2=g3=g5=0) is flagged against      *)
(*       NB6 (which used g2=g3=g5 nonzero).                               *)
(* Everything from the original is preserved.                             *)
(* ===================================================================== *)

ClearAll["Global`*"];

$Assumptions = And[
  Element[{t,x,y,z,c,G,\[Alpha]\[Rho],\[Alpha]\[Nu],\[Alpha]a,\[Alpha]R,\[Alpha]\[Psi],
           m\[Rho],m\[Nu],ma,mR,m\[Psi],g1,g2,g3,g4,g5,g6}, Reals],
  c>0, G>0,
  \[Alpha]\[Rho]>0,\[Alpha]\[Nu]>0,\[Alpha]a>0,\[Alpha]R>0,\[Alpha]\[Psi]>0,
  m\[Rho]>0,m\[Nu]>0,ma>0,mR>0,m\[Psi]>0
];

(* ------------------- C1: CONVENTION (fixed once) ---------------------- *)
(* Coordinates x^mu = (c t, x, y, z); partial_0 = (1/c) partial_t.        *)
(* Flat metric eta_{mu nu} = diag(1,-1,-1,-1).                            *)
(* For L = sum_i (alpha_i/2) eta^{mu nu} d_mu phi_i d_nu phi_i - V,       *)
(* the canonical Hilbert stress-energy is                                 *)
(*     T_{mu nu} = sum_i alpha_i (d_mu phi_i)(d_nu phi_i) - eta_{mu nu} L *)
(* hence energy density T_00 = sum_i alpha_i (d_t phi_i)^2 / c^2  -  L.   *)
Print["[C1] Convention: x^mu=(c t,x,y,z), d_0=(1/c)d_t, eta=diag(1,-1,-1,-1)."];

coords = {t,x,y,z};
spatialCoords = {x,y,z};

laplacian3[f_] := Total[D[f,{#,2}] & /@ spatialCoords];
gradSqSpatial[f_] := Total[(D[f,#]^2) & /@ spatialCoords];
timeSq[f_] := D[f,t]^2;
gradSqMinkowski[f_] := (1/c^2) D[f,t]^2 - gradSqSpatial[f];

Print["[Setup] Complete."];

(* ------------------- Section 2: stabilized five-field sector ---------- *)

ClearAll[\[Rho],\[Nu],a,R,\[Psi]];

\[Rho]f=\[Rho][t,x,y,z];
\[Nu]f=\[Nu][t,x,y,z];
af=a[t,x,y,z];
Rf=R[t,x,y,z];
\[Psi]f=\[Psi][t,x,y,z];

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
   \[Alpha]\[Rho]/2 gradSqMinkowski[\[Rho]f]+
   \[Alpha]\[Nu]/2 gradSqMinkowski[\[Nu]f]+
   \[Alpha]a/2 gradSqMinkowski[af]+
   \[Alpha]R/2 gradSqMinkowski[Rf]+
   \[Alpha]\[Psi]/2 gradSqMinkowski[\[Psi]f]-
   potential5;

Print["[S2] V5 = ", TraditionalForm[potential5]];
Print["[S2] L5 = ", TraditionalForm[lagrangian5]];

(* ---------------- Section 3: effective stress-energy ------------------ *)

(* C2: canonical T_{mu nu} = sum alpha_i d_mu phi_i d_nu phi_i - eta L    *)
(* With d_0=(1/c)d_t, eta_00=1:  T_00 = sum alpha_i (d_t phi_i)^2/c^2 - L *)

fieldData={
   {\[Rho]f,\[Alpha]\[Rho]},
   {\[Nu]f,\[Alpha]\[Nu]},
   {af,\[Alpha]a},
   {Rf,\[Alpha]R},
   {\[Psi]f,\[Alpha]\[Psi]}
};

t00=FullSimplify[
   Sum[fieldData[[i,2]] D[fieldData[[i,1]],t]^2/c^2,{i,1,Length[fieldData]}]-lagrangian5,
   Assumptions->$Assumptions
];

Print["[S3] T_00 (energy density) = ", Expand[t00]];

(* ----------------- Section 4: explicit source density ----------------- *)

timeContribution=FullSimplify[
   Sum[fieldData[[i,2]] D[fieldData[[i,1]],t]^2/(2 c^2),{i,1,Length[fieldData]}],
   Assumptions->$Assumptions];

spatialContribution=FullSimplify[
   Sum[fieldData[[i,2]] gradSqSpatial[fieldData[[i,1]]]/2,{i,1,Length[fieldData]}],
   Assumptions->$Assumptions];

sourceDensity=FullSimplify[
   timeContribution+spatialContribution+potential5,
   Assumptions->$Assumptions];

Print["[S4] sourceDensity = timeContribution + spatialContribution + V."];
Print["[S4] Consistency check  T_00 == sourceDensity : ", 
  FullSimplify[t00-sourceDensity,Assumptions->$Assumptions]===0];

(* ----------------- Section 5: weak-field equation --------------------- *)
(* Newtonian limit: Laplacian[Phi] = (4 Pi G / c^2) T_00.                 *)

ClearAll[\[CapitalPhi]];
\[CapitalPhi]f=\[CapitalPhi][x,y,z];

opfWeakFieldEquation=FullSimplify[
   laplacian3[\[CapitalPhi]f]==4 Pi G sourceDensity/c^2,
   Assumptions->$Assumptions];

Print["[S5] Weak-field equation  Laplacian[Phi] = (4 Pi G/c^2) sourceDensity."];
Print["[S5]   = ", opfWeakFieldEquation];

(* ---------------- Section 6: static homogeneous limit ----------------- *)

staticHomogeneousRules={
   D[\[Rho]f,t]->0,D[\[Nu]f,t]->0,D[af,t]->0,D[Rf,t]->0,D[\[Psi]f,t]->0,
   D[\[Rho]f,x]->0,D[\[Rho]f,y]->0,D[\[Rho]f,z]->0,
   D[\[Nu]f,x]->0,D[\[Nu]f,y]->0,D[\[Nu]f,z]->0,
   D[af,x]->0,D[af,y]->0,D[af,z]->0,
   D[Rf,x]->0,D[Rf,y]->0,D[Rf,z]->0,
   D[\[Psi]f,x]->0,D[\[Psi]f,y]->0,D[\[Psi]f,z]->0
};

staticSourceDensity=FullSimplify[sourceDensity/.staticHomogeneousRules,Assumptions->$Assumptions];
Print["[S6] Static homogeneous sourceDensity = ", staticSourceDensity];

(* ----------------- Section 7: exact vacuum backreaction --------------- *)

vacuumRules={\[Rho]f->0,\[Nu]f->0,af->0,Rf->0,\[Psi]f->0};

vacuumSourceDensity=FullSimplify[
   sourceDensity/.staticHomogeneousRules/.vacuumRules,Assumptions->$Assumptions];
vacuumWeakFieldEquation=FullSimplify[
   opfWeakFieldEquation/.staticHomogeneousRules/.vacuumRules,Assumptions->$Assumptions];

Print["[S7] Vacuum sourceDensity = ", vacuumSourceDensity];
Print["[S7] Vacuum weak-field equation = ", vacuumWeakFieldEquation];

(* ---------------- Section 8: persistence-optimized source ------------- *)

persistenceRule=\[Psi]f->(\[Rho]f-\[Nu]f+af);
optimizedSourceDensity=FullSimplify[sourceDensity/.persistenceRule,Assumptions->$Assumptions];
Print["[S8] Persistence-optimal psi = rho - nu + a."];
Print["[S8] Optimized sourceDensity = ", Expand[optimizedSourceDensity]];

(* ----------------- Section 9: symmetric sector ------------------------ *)
(* C4: NOTE -- NB8/NB9 use g2=g3=g5=0 (diagonal mass + rho-nu, psi(rho-nu), *)
(*     psi-R couplings). NB6 used g2=g3=g, g5=h. Both are legitimate      *)
(*     symmetric reductions; they must not be conflated.                  *)

ClearAll[\[Alpha]0,m0,g,h,s];
symmetricRules={
   \[Alpha]\[Rho]->\[Alpha]0,\[Alpha]\[Nu]->\[Alpha]0,\[Alpha]a->\[Alpha]0,\[Alpha]R->\[Alpha]0,\[Alpha]\[Psi]->\[Alpha]0,
   m\[Rho]->m0,m\[Nu]->m0,ma->m0,mR->m0,m\[Psi]->m0,
   g1->g,g2->0,g3->0,g4->h,g5->0,g6->s
};
$Assumptions=$Assumptions&&\[Alpha]0>0&&m0>0;

optimizedSourceSym=FullSimplify[optimizedSourceDensity/.symmetricRules,Assumptions->$Assumptions];
Print["[S9] Symmetric optimized sourceDensity = ", Expand[optimizedSourceSym]];

(* ---------------- Section 10: MOST-STABLE-POTENTIAL ------------------- *)
(* C3: exact vacuum Hessian eigenvalues and PD conditions.               *)

massMatrixAtZero=FullSimplify[
   (D[potential5,{{\[Rho]f,\[Nu]f,af,Rf,\[Psi]f},2}]/.Thread[{\[Rho]f,\[Nu]f,af,Rf,\[Psi]f}->0])/.symmetricRules,
   Assumptions->$Assumptions];

eigM=FullSimplify[Eigenvalues[massMatrixAtZero],Assumptions->$Assumptions];
pdConditions=FullSimplify[Reduce[And@@Thread[eigM>0],{m0,g,h,s},Reals],Assumptions->$Assumptions];

Print["[S10] Vacuum mass matrix (symmetric) = ", MatrixForm[massMatrixAtZero]];
Print["[S10] Eigenvalues = ", eigM];
Print["[S10] Positive-definiteness conditions = ", pdConditions];
Print["[S10] Spectral gap = ", Min[eigM]];

(* ----------------- Section 11: static optimized Hessian --------------- *)

ClearAll[\[Rho]s,\[Nu]s,as,Rs];
staticOptimizedForm=FullSimplify[
   optimizedSourceSym/.{\[Rho]f->\[Rho]s,\[Nu]f->\[Nu]s,af->as,Rf->Rs}/.staticHomogeneousRules,
   Assumptions->$Assumptions];
staticHessian=FullSimplify[D[staticOptimizedForm,{{\[Rho]s,\[Nu]s,as,Rs},2}],Assumptions->$Assumptions];
Print["[S11] Static optimized source form = ", staticOptimizedForm];
Print["[S11] Static optimized source Hessian = ", MatrixForm[staticHessian]];

(* ----------------- Section 12: example parameter set ------------------ *)

paramsExample={\[Alpha]0->1,m0->2,g->1/4,h->1/3,s->1/5,G->1,c->1};
exampleOptimizedSource=FullSimplify[optimizedSourceSym/.paramsExample];
exampleStaticForm=FullSimplify[staticOptimizedForm/.paramsExample];
exampleStaticHessian=FullSimplify[staticHessian/.paramsExample];
exampleStaticEigenvalues=FullSimplify[Eigenvalues[exampleStaticHessian]];

Print["[S12] Example optimized source = ", exampleOptimizedSource];
Print["[S12] Example static Hessian eigenvalues = ", exampleStaticEigenvalues];

(* ----------------- Section 13: summary -------------------------------- *)

summary=<|
  "T00"->t00,
  "SourceDensity"->sourceDensity,
  "Consistency_T00_eq_sourceDensity"->(FullSimplify[t00-sourceDensity,Assumptions->$Assumptions]===0),
  "WeakFieldEquation"->opfWeakFieldEquation,
  "VacuumSourceDensity"->vacuumSourceDensity,
  "PersistenceOptimalPsi"->"rho - nu + a",
  "OptimizedSourceDensity"->optimizedSourceDensity,
  "VacuumHessianEigenvalues"->eigM,
  "PositiveDefinitenessConditions"->pdConditions,
  "SpectralGap"->Min[eigM]
|>;

Print["[S13] Computed summary = ", summary];

Print["[P8-CORRECTED] Stabilized OPF fields carry effective stress-energy."];
Print["[P8-CORRECTED] T_00 = sourceDensity (energy density); exact vacuum is source-free."];
Print["[P8-CORRECTED] Weak-field: Laplacian[Phi] = (4 Pi G/c^2) sourceDensity."];
Print["[P8-CORRECTED] Most-stable potential requires |g|<m0^2, 2 h^2<m0^2(g+m0^2), s^2<m0^4-2 m0^2 h^2/(g+m0^2)."];
