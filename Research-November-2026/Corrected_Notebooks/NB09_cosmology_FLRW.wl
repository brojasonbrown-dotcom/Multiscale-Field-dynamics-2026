(* ===================================================================== *)
(* OPF Prediction Test 9 -- CORRECTED (military-standard, no info loss)   *)
(* Cosmological Reduction, Homogeneous-Isotropic OPF Backgrounds          *)
(*                                                                        *)
(* Corrections vs. the original notebook:                                 *)
(*   C1. Explicit fixed convention: x^mu = (c t, x,y,z),  d_0 = (1/c)d_t, *)
(*       eta = diag(1,-1,-1,-1).  Then rho = K+V, p = K-V are unambiguous *)
(*       and w = (K-V)/(K+V) -> -1 (potential) / +1 (kinetic).            *)
(*   C2. Friedmann sign convention stated explicitly.                     *)
(*   C3. The most-stable-potential Hessian eigenvalues and PD conditions  *)
(*       are added, matching the corrected NB8.                           *)
(*   C4. The symmetric sector (g2=g3=g5=0) is flagged against NB6.        *)
(* Everything from the original is preserved.                             *)
(* ===================================================================== *)

ClearAll["Global`*"];

$Assumptions = And[
  Element[{t,c,G,scaleFactor,hubble,
           \[Alpha]\[Rho],\[Alpha]\[Nu],\[Alpha]a,\[Alpha]R,\[Alpha]\[Psi],
           m\[Rho],m\[Nu],ma,mR,m\[Psi],g1,g2,g3,g4,g5,g6,
           \[Kappa]p,\[Eta]R,\[Rho]0,\[Nu]0,a0,R0,\[Psi]0}, Reals],
  c>0, G>0, scaleFactor>0,
  \[Alpha]\[Rho]>0,\[Alpha]\[Nu]>0,\[Alpha]a>0,\[Alpha]R>0,\[Alpha]\[Psi]>0,
  m\[Rho]>0,m\[Nu]>0,ma>0,mR>0,m\[Psi]>0,
  \[Kappa]p>0,\[Eta]R>=0
];

(* ------------------- C1: CONVENTION (fixed once) ---------------------- *)
Print["[C1] Convention: x^mu=(c t,x,y,z), d_0=(1/c)d_t, eta=diag(1,-1,-1,-1)."];
Print["[C1] Homogeneous sector: fields depend only on cosmic time t."];

(* ----------------- Section 2: homogeneous fields ---------------------- *)

ClearAll[\[Rho],\[Nu],a,R,\[Psi]];

\[Rho]t=\[Rho][t];
\[Nu]t=\[Nu][t];
at=a[t];
Rt=R[t];
\[Psi]t=\[Psi][t];

(* ---------------- Section 3: FLRW-style reduction --------------------- *)

potentialHom=
   m\[Rho]^2/2 \[Rho]t^2+
   m\[Nu]^2/2 \[Nu]t^2+
   ma^2/2 at^2+
   mR^2/2 Rt^2+
   m\[Psi]^2/2 \[Psi]t^2-
   g1 \[Rho]t \[Nu]t-
   g2 \[Rho]t at-
   g3 \[Nu]t at-
   g4 \[Psi]t (\[Rho]t-\[Nu]t)-
   g5 \[Psi]t at-
   g6 \[Psi]t Rt;

kineticHom=
   \[Alpha]\[Rho]/(2 c^2) \[Rho]'[t]^2+
   \[Alpha]\[Nu]/(2 c^2) \[Nu]'[t]^2+
   \[Alpha]a/(2 c^2) a'[t]^2+
   \[Alpha]R/(2 c^2) R'[t]^2+
   \[Alpha]\[Psi]/(2 c^2) \[Psi]'[t]^2;

energyDensityHom=FullSimplify[kineticHom+potentialHom,Assumptions->$Assumptions];
pressureHom=FullSimplify[kineticHom-potentialHom,Assumptions->$Assumptions];

Print["[S3] Energy density  rho = K + V."];
Print["[S3] Pressure        p   = K - V."];
Print["[S3] Kinetic         K   = sum alpha_i phi_i'^2 /(2 c^2)."];

(* ---------------- Section 4: effective equation of state -------------- *)

wOPF=FullSimplify[pressureHom/energyDensityHom,Assumptions->$Assumptions];
Print["[S4] w = p/rho = (K-V)/(K+V)."];

(* limits *)
slowRollRules={\[Rho]'[t]->0,\[Nu]'[t]->0,a'[t]->0,R'[t]->0,\[Psi]'[t]->0};
wPotentialDominated=FullSimplify[wOPF/.slowRollRules,Assumptions->$Assumptions];
wKineticDominated=FullSimplify[Limit[wOPF,{m\[Rho]->0,m\[Nu]->0,ma->0,mR->0,m\[Psi]->0,g1->0,g2->0,g3->0,g4->0,g5->0,g6->0}],Assumptions->$Assumptions];

Print["[S4] w -> ", wPotentialDominated, "  (potential-dominated / slow-roll)"];
Print["[S4] w -> ", wKineticDominated, "  (kinetic-dominated)"];

(* ---------------- Section 5: persistence functional ------------------- *)

persistenceHom=
   \[Kappa]p/2 (\[Psi]t-(\[Rho]t-\[Nu]t+at))^2+
   \[Eta]R/2 Rt^2;

persistenceSolvePsi=FullSimplify[Solve[D[persistenceHom,\[Psi]t]==0,\[Psi]t],Assumptions->$Assumptions];

Print["[S5] Persistence density = ", TraditionalForm[persistenceHom]];
Print["[S5] Persistence-optimal psi = ", persistenceSolvePsi];

(* ---------------- Section 6: persistence-optimized source ------------- *)

optimizedEnergyDensity=FullSimplify[energyDensityHom/.persistenceSolvePsi[[1]],Assumptions->$Assumptions];
optimizedPressure=FullSimplify[pressureHom/.persistenceSolvePsi[[1]],Assumptions->$Assumptions];
optimizedW=FullSimplify[optimizedPressure/optimizedEnergyDensity,Assumptions->$Assumptions];

Print["[S6] Optimized rho, p, w computed."];

(* ---------------- Section 7: Friedmann equations ---------------------- *)
(* C2: standard FLRW:  H^2 = 8 Pi G/3 rho ;  a''/a = -4 Pi G/3 (rho+3p).  *)

ClearAll[H,aScale];

friedmannOPF=FullSimplify[H[t]^2==(8 Pi G/3) optimizedEnergyDensity,Assumptions->$Assumptions];
accelerationOPF=FullSimplify[aScale''[t]/aScale[t]==-(4 Pi G/3)(optimizedEnergyDensity+3 optimizedPressure),Assumptions->$Assumptions];

Print["[S7] Friedmann: H^2 = 8 Pi G/3 rho."];
Print["[S7] Acceleration: a''/a = -4 Pi G/3 (rho + 3p)."];

(* ---------------- Section 8: exact vacuum cosmology ------------------- *)

vacuumRules={
   \[Rho]t->0,\[Nu]t->0,at->0,Rt->0,\[Psi]t->0,
   \[Rho]'[t]->0,\[Nu]'[t]->0,a'[t]->0,R'[t]->0,\[Psi]'[t]->0
};

vacuumEnergy=FullSimplify[optimizedEnergyDensity/.vacuumRules,Assumptions->$Assumptions];
vacuumPressure=FullSimplify[optimizedPressure/.vacuumRules,Assumptions->$Assumptions];
vacuumW=FullSimplify[optimizedW/.vacuumRules,Assumptions->$Assumptions];

Print["[S8] Vacuum rho = ", vacuumEnergy, "  (zero -> no built-in Lambda)"];
Print["[S8] Vacuum p   = ", vacuumPressure];
Print["[S8] Vacuum w   = ", vacuumW];

(* ---------------- Section 9: constant nonzero configurations ---------- *)

constantRules={
   \[Rho]t->\[Rho]0,\[Nu]t->\[Nu]0,at->a0,Rt->R0,\[Psi]t->\[Psi]0,
   \[Rho]'[t]->0,\[Nu]'[t]->0,a'[t]->0,R'[t]->0,\[Psi]'[t]->0
};

constantEnergy=FullSimplify[optimizedEnergyDensity/.constantRules,Assumptions->$Assumptions];
constantPressure=FullSimplify[optimizedPressure/.constantRules,Assumptions->$Assumptions];
constantW=FullSimplify[constantPressure/constantEnergy,Assumptions->$Assumptions];

Print["[S9] Constant-config w = p/rho."];
Print["[S9] (Any static homogeneous config has p = -rho, w = -1.)"];

(* ---------------- Section 10: symmetric sector ------------------------ *)
(* C4: same symmetric reduction as corrected NB8 (g2=g3=g5=0).            *)

ClearAll[\[Alpha]0,m0,g,h,s];
symmetricRules={
   \[Alpha]\[Rho]->\[Alpha]0,\[Alpha]\[Nu]->\[Alpha]0,\[Alpha]a->\[Alpha]0,\[Alpha]R->\[Alpha]0,\[Alpha]\[Psi]->\[Alpha]0,
   m\[Rho]->m0,m\[Nu]->m0,ma->m0,mR->m0,m\[Psi]->m0,
   g1->g,g2->0,g3->0,g4->h,g5->0,g6->s
};
$Assumptions=$Assumptions&&\[Alpha]0>0&&m0>0;

symmetricEnergy=FullSimplify[optimizedEnergyDensity/.symmetricRules,Assumptions->$Assumptions];
symmetricPressure=FullSimplify[optimizedPressure/.symmetricRules,Assumptions->$Assumptions];
symmetricW=FullSimplify[symmetricPressure/symmetricEnergy,Assumptions->$Assumptions];

Print["[S10] Symmetric optimized rho/p/w computed."];

(* ---------------- Section 11: MOST-STABLE-POTENTIAL ------------------- *)
(* C3: exact vacuum Hessian eigenvalues and PD conditions.               *)

massMatrixAtZero=FullSimplify[
   (D[potentialHom,{{\[Rho]t,\[Nu]t,at,Rt,\[Psi]t},2}]/.Thread[{\[Rho]t,\[Nu]t,at,Rt,\[Psi]t}->0])/.symmetricRules,
   Assumptions->$Assumptions];

eigM=FullSimplify[Eigenvalues[massMatrixAtZero],Assumptions->$Assumptions];
pdConditions=FullSimplify[Reduce[And@@Thread[eigM>0],{m0,g,h,s},Reals],Assumptions->$Assumptions];

Print["[S11] Vacuum mass matrix (symmetric) = ", MatrixForm[massMatrixAtZero]];
Print["[S11] Eigenvalues = ", eigM];
Print["[S11] Positive-definiteness = ", pdConditions];
Print["[S11] Spectral gap = ", Min[eigM]];

(* ---------------- Section 12: slow-roll regime ------------------------ *)

slowRollEnergy=FullSimplify[optimizedEnergyDensity/.slowRollRules,Assumptions->$Assumptions];
slowRollPressure=FullSimplify[optimizedPressure/.slowRollRules,Assumptions->$Assumptions];
slowRollW=FullSimplify[slowRollPressure/slowRollEnergy,Assumptions->$Assumptions];

Print["[S12] Slow-roll w = ", slowRollW];

(* ---------------- Section 13: example parameter set ------------------- *)

paramsExample={\[Alpha]0->1,m0->2,g->1/4,h->1/3,s->1/5,\[Kappa]p->2,\[Eta]R->1,G->1,c->1};
exampleEnergy=FullSimplify[symmetricEnergy/.paramsExample];
examplePressure=FullSimplify[symmetricPressure/.paramsExample];
exampleSlowRollW=FullSimplify[slowRollW/.symmetricRules/.paramsExample];

Print["[S13] Example rho = ", exampleEnergy];
Print["[S13] Example p   = ", examplePressure];
Print["[S13] Example slow-roll w = ", exampleSlowRollW];

(* ---------------- Section 14: summary -------------------------------- *)

summary=<|
  "EnergyDensity"->energyDensityHom,
  "Pressure"->pressureHom,
  "EquationOfState"->wOPF,
  "wPotentialDominated"->wPotentialDominated,
  "wKineticDominated"->wKineticDominated,
  "PersistenceOptimalPsi"->persistenceSolvePsi,
  "OptimizedEquationOfState"->optimizedW,
  "VacuumEnergy"->vacuumEnergy,
  "VacuumPressure"->vacuumPressure,
  "ConstantConfigW"->constantW,
  "SlowRollW"->slowRollW,
  "VacuumHessianEigenvalues"->eigM,
  "PositiveDefinitenessConditions"->pdConditions,
  "SpectralGap"->Min[eigM]
|>;

Print["[S14] Computed summary = ", summary];

Print["[P9-CORRECTED] Exact vacuum is cosmologically inert (no built-in Lambda)."];
Print["[P9-CORRECTED] Nonzero static homogeneous configurations give w = -1 (dark-energy-like)."];
Print["[P9-CORRECTED] w = (K-V)/(K+V): +1 kinetic-dominated, -1 potential-dominated."];
Print["[P9-CORRECTED] Most-stable potential requires |g|<m0^2, 2 h^2<m0^2(g+m0^2), s^2<m0^4-2 m0^2 h^2/(g+m0^2)."];
