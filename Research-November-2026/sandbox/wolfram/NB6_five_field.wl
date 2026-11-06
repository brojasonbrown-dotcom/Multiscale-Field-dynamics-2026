(* Auto-extracted verbatim from: 6 -Five-Field Effective Model, Persistence Functional.nb *)

(* ===================================================================== *)
(* OPF Prediction Test 6 -- Five-Field Effective Model                    *)
(* Persistence Functional, Readout Separation, and Exact Linear Spectrum  *)
(* ===================================================================== *)

(* --------------------------- Section 1 -------------------------------- *)
(* Kernel setup                                                           *)
(* --------------------------------------------------------------------- *)

ClearAll["Global`*"];

$Assumptions=And[
  Element[
    {
      t,x,y,z,c,
      \[Alpha]\[Rho],\[Alpha]\[Nu],\[Alpha]a,\[Alpha]R,\[Alpha]\[Psi],
      m\[Rho],m\[Nu],ma,mR,m\[Psi],
      g1,g2,g3,g4,g5,g6,
      \[Kappa]p,\[Eta]R,\[Lambda]R,
      \[CurlyEpsilon],q,k2,\[Omega],
      \[Rho]0,\[Nu]0,a0,R0,\[Psi]0,
      \[Alpha]0,m0,g,h,s
    },
    Reals
  ],
  c>0,
  \[Alpha]\[Rho]>0,\[Alpha]\[Nu]>0,\[Alpha]a>0,\[Alpha]R>0,\[Alpha]\[Psi]>0,
  m\[Rho]>0,m\[Nu]>0,ma>0,mR>0,m\[Psi]>0,
  \[Kappa]p>0,\[Eta]R>=0,\[Lambda]R>=0,
  k2>=0,
  \[Alpha]0>0,m0>0
];

coords={t,x,y,z};
spatialCoords={x,y,z};

laplacian3[f_]:=Total[D[f,{#,2}] & /@ spatialCoords];
box[f_]:=(1/c^2) D[f,{t,2}]-laplacian3[f];
gradSq[f_]:=(1/c^2) D[f,t]^2-Total[D[f,#]^2 & /@ spatialCoords];

planeWave=Exp[I (kx x+ky y+kz z-\[Omega] t)];
planeWaveRules={
  box[a_. planeWave]:>(k2-\[Omega]^2/c^2) a planeWave,
  kx^2+ky^2+kz^2->k2
};
qRule=q->(\[Omega]^2/c^2-k2);

Print["[S1] Setup complete."];

(* --------------------------- Section 2 -------------------------------- *)
(* Five-field ontic state                                                 *)
(* --------------------------------------------------------------------- *)

ClearAll[\[Rho],\[Nu],a,R,\[Psi]];

\[Rho]f=\[Rho][t,x,y,z];
\[Nu]f=\[Nu][t,x,y,z];
af=a[t,x,y,z];
Rf=R[t,x,y,z];
\[Psi]f=\[Psi][t,x,y,z];

fieldVector={\[Rho]f,\[Nu]f,af,Rf,\[Psi]f};
fieldSymbols={\[Rho],\[Nu],a,R,\[Psi]};

Print["[S2] Ontic fields = ",fieldSymbols];

(* --------------------------- Section 3 -------------------------------- *)
(* Quadratic effective potential and Lagrangian                           *)
(* --------------------------------------------------------------------- *)

potential5=
  (m\[Rho]^2/2) \[Rho]f^2+
  (m\[Nu]^2/2) \[Nu]f^2+
  (ma^2/2) af^2+
  (mR^2/2) Rf^2+
  (m\[Psi]^2/2) \[Psi]f^2-
  g1 \[Rho]f \[Nu]f-
  g2 \[Rho]f af-
  g3 \[Nu]f af-
  g4 \[Psi]f (\[Rho]f-\[Nu]f)-
  g5 \[Psi]f af-
  g6 \[Psi]f Rf;

lagrangian5=
  (\[Alpha]\[Rho]/2) gradSq[\[Rho]f]+
  (\[Alpha]\[Nu]/2) gradSq[\[Nu]f]+
  (\[Alpha]a/2) gradSq[af]+
  (\[Alpha]R/2) gradSq[Rf]+
  (\[Alpha]\[Psi]/2) gradSq[\[Psi]f]-
  potential5;

Print["[S3] Potential V = ",TraditionalForm[potential5]];
Print["[S3] Lagrangian L = ",TraditionalForm[lagrangian5]];

(* --------------------------- Section 4 -------------------------------- *)
(* Euler-Lagrange equations                                               *)
(* --------------------------------------------------------------------- *)

ClearAll[eulerOperator];

eulerOperator[lag_,field_]:=FullSimplify[
  D[lag,field]-Total[D[D[lag,D[field,#]],#] & /@ coords],
  Assumptions->$Assumptions
];

euler5=eulerOperator[lagrangian5,#] & /@ fieldVector;
expectedEuler5={
  \[Alpha]\[Rho] box[\[Rho]f]+m\[Rho]^2 \[Rho]f-g1 \[Nu]f-g2 af-g4 \[Psi]f,
  \[Alpha]\[Nu] box[\[Nu]f]+m\[Nu]^2 \[Nu]f-g1 \[Rho]f-g3 af+g4 \[Psi]f,
  \[Alpha]a box[af]+ma^2 af-g2 \[Rho]f-g3 \[Nu]f-g5 \[Psi]f,
  \[Alpha]R box[Rf]+mR^2 Rf-g6 \[Psi]f,
  \[Alpha]\[Psi] box[\[Psi]f]+m\[Psi]^2 \[Psi]f-g4 (\[Rho]f-\[Nu]f)-g5 af-g6 Rf
};

eulerCheck=FullSimplify[Thread[euler5==expectedEuler5],Assumptions->$Assumptions];

Print["[S4] Euler-Lagrange equations = ",Thread[euler5==0]];
Print["[S4] EL match expected form (all True) = ",eulerCheck];

(* --------------------------- Section 5 -------------------------------- *)
(* Exact homogeneous vacuum equations                                     *)
(* --------------------------------------------------------------------- *)

vacuumSubRules={
  \[Rho]f->\[Rho]0,
  \[Nu]f->\[Nu]0,
  af->a0,
  Rf->R0,
  \[Psi]f->\[Psi]0
};

vacuumGradient=FullSimplify[
  (D[potential5,#] & /@ fieldVector) /. vacuumSubRules,
  Assumptions->$Assumptions
];

vacuumEquations=Thread[vacuumGradient==0];

vacuumLinearSystem=CoefficientArrays[
  vacuumGradient,
  {\[Rho]0,\[Nu]0,a0,R0,\[Psi]0}
];

vacuumMatrix=Normal[vacuumLinearSystem[[2]]];
vacuumConstantVector=Normal[vacuumLinearSystem[[1]]];

vacuumSolve=FullSimplify[
  Solve[vacuumEquations,{\[Rho]0,\[Nu]0,a0,R0,\[Psi]0},Reals],
  Assumptions->$Assumptions
];

Print["[S5] Homogeneous vacuum equations = ",vacuumEquations];
Print["[S5] Vacuum coefficient matrix = ",MatrixForm[vacuumMatrix]];
Print["[S5] Vacuum solution set = ",vacuumSolve];

(* --------------------------- Section 6 -------------------------------- *)
(* Mass matrix / Hessian at the vacuum                                    *)
(* --------------------------------------------------------------------- *)

massMatrix5=FullSimplify[
  D[potential5,{{\[Rho]f,\[Nu]f,af,Rf,\[Psi]f},2}],
  Assumptions->$Assumptions
];

massMatrixAtZero=FullSimplify[
  massMatrix5 /. Thread[fieldVector->ConstantArray[0,5]],
  Assumptions->$Assumptions
];

Print["[S6] Mass/Hessian matrix at the origin = ",MatrixForm[massMatrixAtZero]];

(* --------------------------- Section 7 -------------------------------- *)
(* Plane-wave stiffness matrix                                            *)
(* --------------------------------------------------------------------- *)

K5[q_]:={
  {m\[Rho]^2-\[Alpha]\[Rho] q,-g1,-g2,0,-g4},
  {-g1,m\[Nu]^2-\[Alpha]\[Nu] q,-g3,0,g4},
  {-g2,-g3,ma^2-\[Alpha]a q,0,-g5},
  {0,0,0,mR^2-\[Alpha]R q,-g6},
  {-g4,g4,-g5,-g6,m\[Psi]^2-\[Alpha]\[Psi] q}
};

detK5=FullSimplify[Factor[Det[K5[q]]],Assumptions->$Assumptions];

Print["[S7] K5(q) = ",MatrixForm[K5[q]]];
Print["[S7] det K5(q) = ",detK5];

(* --------------------------- Section 8 -------------------------------- *)
(* Linearized plane-wave derivation check                                 *)
(* --------------------------------------------------------------------- *)

ClearAll[rhoAmp,nuAmp,aAmp,RAmp,psiAmp];
planeAnsatz={
  \[Rho]f->rhoAmp planeWave,
  \[Nu]f->nuAmp planeWave,
  af->aAmp planeWave,
  Rf->RAmp planeWave,
  \[Psi]f->psiAmp planeWave
};

planeEqs=FullSimplify[
  (expectedEuler5 /. planeAnsatz /. planeWaveRules)/planeWave,
  Assumptions->$Assumptions
];

stiffnessCheck=FullSimplify[
  planeEqs==K5[\[Omega]^2/c^2-k2].{rhoAmp,nuAmp,aAmp,RAmp,psiAmp},
  Assumptions->$Assumptions
];

Print["[S8] Plane-wave equations = ",planeEqs];
Print["[S8] Plane-wave matrix check = ",stiffnessCheck];

(* --------------------------- Section 9 -------------------------------- *)
(* Symmetric parameter reduction                                          *)
(* --------------------------------------------------------------------- *)

symmetryRules={
  \[Alpha]\[Rho]->\[Alpha]0,\[Alpha]\[Nu]->\[Alpha]0,\[Alpha]a->\[Alpha]0,\[Alpha]R->\[Alpha]0,\[Alpha]\[Psi]->\[Alpha]0,
  m\[Rho]->m0,m\[Nu]->m0,ma->m0,mR->m0,m\[Psi]->m0,
  g1->g,g2->g,g3->g,g4->h,g5->h,g6->s
};

K5Sym[q_]=FullSimplify[K5[q] /. symmetryRules,Assumptions->$Assumptions];
detK5Sym=FullSimplify[Factor[Det[K5Sym[q]]],Assumptions->$Assumptions];
rootsSym=FullSimplify[Solve[detK5Sym==0,q],Assumptions->$Assumptions];

Print["[S9] Symmetric K5(q) = ",MatrixForm[K5Sym[q]]];
Print["[S9] Symmetric determinant = ",detK5Sym];
Print["[S9] Symmetric q-roots = ",rootsSym];

(* --------------------------- Section 10 ------------------------------- *)
(* Canonical momenta and Hamiltonian density                              *)
(* --------------------------------------------------------------------- *)

\[Pi]\[Rho]=FullSimplify[D[lagrangian5,D[\[Rho]f,t]],Assumptions->$Assumptions];
\[Pi]\[Nu]=FullSimplify[D[lagrangian5,D[\[Nu]f,t]],Assumptions->$Assumptions];
\[Pi]a=FullSimplify[D[lagrangian5,D[af,t]],Assumptions->$Assumptions];
\[Pi]R=FullSimplify[D[lagrangian5,D[Rf,t]],Assumptions->$Assumptions];
\[Pi]\[Psi]=FullSimplify[D[lagrangian5,D[\[Psi]f,t]],Assumptions->$Assumptions];

hamiltonianDensity5=FullSimplify[
  \[Pi]\[Rho] D[\[Rho]f,t]+\[Pi]\[Nu] D[\[Nu]f,t]+\[Pi]a D[af,t]+\[Pi]R D[Rf,t]+\[Pi]\[Psi] D[\[Psi]f,t]-lagrangian5,
  Assumptions->$Assumptions
];

Print["[S10] Canonical momenta = ",<|"\[Pi]\[Rho]"->\[Pi]\[Rho],"\[Pi]\[Nu]"->\[Pi]\[Nu],"\[Pi]a"->\[Pi]a,"\[Pi]R"->\[Pi]R,"\[Pi]\[Psi]"->\[Pi]\[Psi]|>];
Print["[S10] Hamiltonian density = ",TraditionalForm[Expand[hamiltonianDensity5]]];

(* --------------------------- Section 11 ------------------------------- *)
(* Local vacuum energy and stability conditions                           *)
(* --------------------------------------------------------------------- *)

zeroFieldRules=Thread[fieldVector->ConstantArray[0,5]];
zeroDerivativeRules=Thread[Flatten[(D[#,#2] & @@@ Tuples[{fieldVector,coords}]) ]->0];

vacuumPotentialValue=FullSimplify[potential5 /. zeroFieldRules,Assumptions->$Assumptions];
vacuumHamiltonianValue=FullSimplify[hamiltonianDensity5 /. zeroFieldRules /. zeroDerivativeRules,Assumptions->$Assumptions];

principalMinor1=FullSimplify[massMatrixAtZero[[1,1]],Assumptions->$Assumptions];
principalMinor2=FullSimplify[Det[massMatrixAtZero[[1 ;; 2,1 ;; 2]]],Assumptions->$Assumptions];
principalMinor3=FullSimplify[Det[massMatrixAtZero[[1 ;; 3,1 ;; 3]]],Assumptions->$Assumptions];
principalMinor4=FullSimplify[Det[massMatrixAtZero[[1 ;; 4,1 ;; 4]]],Assumptions->$Assumptions];
principalMinor5=FullSimplify[Det[massMatrixAtZero],Assumptions->$Assumptions];

Print["[S11] Vacuum potential at origin = ",vacuumPotentialValue];
Print["[S11] Vacuum Hamiltonian at origin = ",vacuumHamiltonianValue];
Print["[S11] Leading principal minors = ",
  <|"\[CapitalDelta]1"->principalMinor1,"\[CapitalDelta]2"->principalMinor2,"\[CapitalDelta]3"->principalMinor3,"\[CapitalDelta]4"->principalMinor4,"\[CapitalDelta]5"->principalMinor5|>
];

(* --------------------------- Section 12 ------------------------------- *)
(* Persistence functional                                                 *)
(* --------------------------------------------------------------------- *)

persistenceDensity=
  (\[Kappa]p/2) (\[Psi]f-(\[Rho]f-\[Nu]f+af))^2+
  (\[Eta]R/2) Rf^2+
  (\[Lambda]R/2) Total[D[Rf,#]^2 & /@ spatialCoords];

Print["[S12] Persistence density = ",TraditionalForm[persistenceDensity]];

(* --------------------------- Section 13 ------------------------------- *)
(* Persistence-optimal realized field                                     *)
(* --------------------------------------------------------------------- *)

persistenceStationaryPsi=FullSimplify[
  Solve[D[persistenceDensity,\[Psi]f]==0,\[Psi]f],
  Assumptions->$Assumptions
];

Print["[S13] Persistence-optimal \[Psi] = ",persistenceStationaryPsi];

(* --------------------------- Section 14 ------------------------------- *)
(* Readout operator and optimized readout                                 *)
(* --------------------------------------------------------------------- *)

readoutOperator[\[Psi]Expr_,RExpr_]:=FullSimplify[\[Psi]Expr/(1+RExpr^2),Assumptions->$Assumptions];

rawReadout=readoutOperator[\[Psi]f,Rf];
optimizedReadout=FullSimplify[rawReadout /. persistenceStationaryPsi[[1]],Assumptions->$Assumptions];

Print["[S14] Raw readout operator = ",rawReadout];
Print["[S14] Optimized readout = ",optimizedReadout];

(* --------------------------- Section 15 ------------------------------- *)
(* Exact persistence/readout interpretation                               *)
(* --------------------------------------------------------------------- *)

Print["[S15] Computed statement: \[Psi]_* = \[Rho] - \[Nu] + 
a under persistence optimization."];
Print["[S15] Computed statement: readout is suppressed by the 
factor 1/(1 + R^2)."];

(* --------------------------- Section 16 ------------------------------- *)
(* Example stable symmetric parameter set                                 *)
(* --------------------------------------------------------------------- *)

paramsExample={
  \[Alpha]0->1,
  m0->3,
  g->1/2,
  h->1/3,
  s->1/4,
  \[Kappa]p->2,
  \[Eta]R->1,
  \[Lambda]R->1/2
};

exampleDet=FullSimplify[detK5Sym /. paramsExample];
exampleRootsExact=rootsSym /. paramsExample;
exampleRootsNumeric=N[q /. exampleRootsExact,30];
exampleMassMatrix=FullSimplify[massMatrixAtZero /. symmetryRules /. paramsExample];
exampleMassEigenvalues=N[Eigenvalues[exampleMassMatrix],30];
examplePersistencePsi=FullSimplify[persistenceStationaryPsi /. paramsExample];
exampleOptimizedReadout=FullSimplify[optimizedReadout /. paramsExample];

Print["[S16] Example determinant = ",exampleDet];
Print["[S16] Example q-roots (exact) = ",exampleRootsExact];
Print["[S16] Example q-roots (numeric) = ",exampleRootsNumeric];
Print["[S16] Example mass matrix = ",MatrixForm[exampleMassMatrix]];
Print["[S16] Example mass eigenvalues = ",exampleMassEigenvalues];
Print["[S16] Example persistence-optimal \[Psi] = ",examplePersistencePsi];
Print["[S16] Example optimized readout = ",exampleOptimizedReadout];

(* --------------------------- Section 17 ------------------------------- *)
(* Spectral stability test in the example regime                          *)
(* --------------------------------------------------------------------- *)

examplePositiveQ=FullSimplify[And @@ Thread[exampleRootsNumeric>0]];
exampleAsymptoticMassStability=FullSimplify[And @@ Thread[exampleMassEigenvalues>0]];

Print["[S17] Example q-roots all positive? = ",examplePositiveQ];
Print["[S17] Example mass eigenvalues all positive? = ",exampleAsymptoticMassStability];

(* --------------------------- Section 18 ------------------------------- *)
(* Dimensional consistency relations                                      *)
(* --------------------------------------------------------------------- *)

dimensionRelations=<|
  "[\[Alpha]_i]"->"field-independent kinetic coefficient with dimensions of 
action density times length^2 / field^2",
  "[m_i^2]"->"inverse length^2 in naturalized relativistic units",
  "[g_i]"->"same as mass-squared when fields share common 
dimension",
  "[\[Kappa]p]"->"same dimensions as local quadratic persistence density 
coefficient",
  "[\[Eta]R]"->"same dimensions as mass-squared in the R sector",
  "[\[Lambda]R]"->"gradient-weight coefficient for persistence in the R 
sector"
|>;

Print["[S18] Dimensional consistency summary = ",dimensionRelations];

(* --------------------------- Section 19 ------------------------------- *)
(* Compact prediction summary                                             *)
(* --------------------------------------------------------------------- *)

predictions=<|
  "VacuumSolution"->vacuumSolve,
  "MassMatrixAtOrigin"->massMatrixAtZero,
  "DispersionDeterminant"->detK5,
  "SymmetricDispersionDeterminant"->detK5Sym,
  "PersistenceOptimalPsi"->persistenceStationaryPsi,
  "OptimizedReadout"->optimizedReadout,
  "ExampleRootsNumeric"->exampleRootsNumeric,
  "ExampleMassEigenvalues"->exampleMassEigenvalues
|>;

Print["[S19] Computed prediction summary = ",predictions];

(* --------------------------- Section 20 ------------------------------- *)
(* Final conclusions                                                      *)
(* --------------------------------------------------------------------- *)

Print["[P6] The five-field model separates ontic dynamics, 
persistence scoring, and readout mapping."];
Print["[P6] The homogeneous vacuum equations are exactly 
solvable because the effective theory is quadratic."];
Print["[P6] The full linear spectrum is encoded in the exact 
determinant det K5(q)."];
Print["[P6] In the persistence-optimized regime, the realized 
field obeys \[Psi]_* = \[Rho] - \[Nu] + a."];
Print["[P6] The associated optimized readout is (\[Rho] - 
\[Nu] + a)/(1 + R^2)."];
Print["[P6] This yields a concrete testable separation: 
source density and anisotropy increase realized content, void density 
decreases it, and resolution load suppresses readout."];
