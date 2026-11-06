(* Auto-extracted verbatim from: 5B-Stabilised vacuum.nb *)

(* ===================================================================== *)
(* OPF Prediction Test 5B -- Corrected Spectrum, Dimensions, Domain Wall  *)
(* ===================================================================== *)

(* --------------------------- Section 1 -------------------------------- *)
(* Kernel setup                                                           *)
(* --------------------------------------------------------------------- *)

ClearAll["Global`*"];

$Assumptions=And[
  Element[{t,x,c,\[Alpha],\[Beta],\[Mu],\[Lambda]\[Rho],\[Lambda]r,\[Lambda]\[Sigma],\[Lambda]c,v\[Rho],vr,q,k,\[Omega],\[CurlyEpsilon]},Reals],
  c>0,
  \[Alpha]>0,\[Beta]>0,\[Mu]>0,
  \[Lambda]\[Rho]>0,\[Lambda]r>0,\[Lambda]c>=0,
  v\[Rho]>0,vr>=0,k>=0
];

coords={t,x};

box1D[f_]:=(1/c^2) D[f,{t,2}]-D[f,{x,2}];

planeWave=Exp[I (k x-\[Omega] t)];
planeWaveRule=box1D[a_. planeWave]:>(k^2-\[Omega]^2/c^2) a planeWave;
qRule=q->(\[Omega]^2/c^2-k^2);

Print["[S1] Setup complete."];

(* --------------------------- Section 2 -------------------------------- *)
(* Corrected stabilized potential                                         *)
(* --------------------------------------------------------------------- *)

potential[\[Rho]_,\[Sigma]_,r_]:=
  \[Lambda]\[Rho] (\[Rho]^2-v\[Rho]^2)^2+
  \[Lambda]r (r^2-vr^2)^2+
  \[Lambda]\[Sigma] \[Sigma]^2+
  \[Lambda]c \[Rho]^2 \[Sigma]^2+
  \[Sigma] (\[Rho]-v\[Rho])+
  Exp[\[Sigma]] r^2;

candidateVacuum={\[Rho]->v\[Rho],\[Sigma]->0,r->0};

gradPotential=FullSimplify[D[potential[\[Rho],\[Sigma],r],#] & /@ {\[Rho],\[Sigma],r},Assumptions->$Assumptions];
stationaryCheck=FullSimplify[gradPotential /. candidateVacuum,Assumptions->$Assumptions];

vacuumValue=FullSimplify[potential[\[Rho],\[Sigma],r] /. candidateVacuum,Assumptions->$Assumptions];

Print["[S2] V(\[Rho],\[Sigma],r) = ",TraditionalForm[potential[\[Rho],\[Sigma],r]]];
Print["[S2] Candidate vacuum = ",candidateVacuum];
Print["[S2] \[Del]V at vacuum = ",stationaryCheck];
Print["[S2] Vacuum potential value = ",vacuumValue];

(* --------------------------- Section 3 -------------------------------- *)
(* Exact local Hessian and positivity conditions                          *)
(* --------------------------------------------------------------------- *)

hessianVac=FullSimplify[
  D[potential[\[Rho],\[Sigma],r],{{\[Rho],\[Sigma],r},2}] /. candidateVacuum,
  Assumptions->$Assumptions
];

eigenVac=FullSimplify[Eigenvalues[hessianVac],Assumptions->$Assumptions];

minor1=FullSimplify[hessianVac[[1,1]],Assumptions->$Assumptions];
mixedBlock=hessianVac[[1 ;; 2,1 ;; 2]];
mixedDet=FullSimplify[Det[mixedBlock],Assumptions->$Assumptions];
minor3=FullSimplify[Det[hessianVac],Assumptions->$Assumptions];

Print["[S3] Hessian at vacuum = ",MatrixForm[hessianVac]];
Print["[S3] Hessian eigenvalues = ",eigenVac];
Print["[S3] \[CapitalDelta]1 = ",minor1];
Print["[S3] \[CapitalDelta]2 = ",mixedDet];
Print["[S3] \[CapitalDelta]3 = ",minor3];
Print["[S3] Local positivity conditions = ",
  FullSimplify[
    Reduce[minor1>0&&mixedDet>0&&minor3>0,{\[Lambda]\[Rho],\[Lambda]r,\[Lambda]\[Sigma],\[Lambda]c,v\[Rho],vr},Reals],
    Assumptions->$Assumptions
  ]
];

(* --------------------------- Section 4 -------------------------------- *)
(* Quadratic fluctuation Lagrangian                                       *)
(* --------------------------------------------------------------------- *)

ClearAll[u,s,w];

\[Rho]f=\[Rho][t,x];
\[Sigma]f=\[Sigma][t,x];
rf=r[t,x];

lagrangian=
  (\[Alpha]/2) ((1/c^2) D[\[Rho]f,t]^2-D[\[Rho]f,x]^2)+
  (\[Beta]/2) ((1/c^2) D[\[Sigma]f,t]^2-D[\[Sigma]f,x]^2)+
  (\[Mu]/2) ((1/c^2) D[rf,t]^2-D[rf,x]^2)-
  potential[\[Rho]f,\[Sigma]f,rf];

uf=u[t,x];
sf=s[t,x];
wf=w[t,x];

promoteRules={
  \[Rho][t,x]:>v\[Rho]+\[CurlyEpsilon] uf,
  \[Sigma][t,x]:>\[CurlyEpsilon] sf,
  r[t,x]:>\[CurlyEpsilon] wf,
  Derivative[a_,b_][\[Rho]][t,x]:>\[CurlyEpsilon] Derivative[a,b][u][t,x],
  Derivative[a_,b_][\[Sigma]][t,x]:>\[CurlyEpsilon] Derivative[a,b][s][t,x],
  Derivative[a_,b_][r][t,x]:>\[CurlyEpsilon] Derivative[a,b][w][t,x]
};

quadLag=FullSimplify[
  Coefficient[Normal@Series[lagrangian /. promoteRules,{\[CurlyEpsilon],0,2}],\[CurlyEpsilon],2],
  Assumptions->$Assumptions
];

Print["[S4] Quadratic Lagrangian = ",quadLag];

(* --------------------------- Section 5 -------------------------------- *)
(* Linearized equations and stiffness matrix                              *)
(* --------------------------------------------------------------------- *)

eulerOperator[lag_,field_]:=FullSimplify[
  D[lag,field]-D[D[lag,D[field,t]],t]-D[D[lag,D[field,x]],x],
  Assumptions->$Assumptions
];

quadEuler=FullSimplify[
  {
    eulerOperator[quadLag,uf],
    eulerOperator[quadLag,sf],
    eulerOperator[quadLag,wf]
  },
  Assumptions->$Assumptions
];

massMatrix=hessianVac;

KofQ[q_]:={
  {-\[Alpha] q+massMatrix[[1,1]],massMatrix[[1,2]],0},
  {massMatrix[[2,1]],-\[Beta] q+massMatrix[[2,2]],0},
  {0,0,-\[Mu] q+massMatrix[[3,3]]}
};

detK=FullSimplify[Factor[Det[KofQ[q]]],Assumptions->$Assumptions];
qRoots=FullSimplify[Solve[detK==0,q],Assumptions->$Assumptions];

Print["[S5] Linearized Euler equations = ",quadEuler];
Print["[S5] K(q) = ",MatrixForm[KofQ[q]]];
Print["[S5] det K(q) = ",detK];
Print["[S5] q-roots = ",qRoots];

(* --------------------------- Section 6 -------------------------------- *)
(* Mixed-sector characteristic roots in closed form                       *)
(* --------------------------------------------------------------------- *)

mixedQPoly=FullSimplify[Det[KofQ[q][[1 ;; 2,1 ;; 2]]],Assumptions->$Assumptions];
mixedQRoots=FullSimplify[Solve[mixedQPoly==0,q],Assumptions->$Assumptions];
rQRoot=FullSimplify[Solve[KofQ[q][[3,3]]==0,q],Assumptions->$Assumptions];

Print["[S6] Mixed-sector polynomial = ",mixedQPoly];
Print["[S6] Mixed-sector q-roots = ",mixedQRoots];
Print["[S6] r-sector q-root = ",rQRoot];

(* --------------------------- Section 7 -------------------------------- *)
(* Dimensional analysis audit                                             *)
(* --------------------------------------------------------------------- *)

Print["[S7] Dimensional audit for 1D static reduction:"];
Print["[S7] If [x]=L and [\[Rho]]=[\[Sigma]]=[r]=F, then to 
make the static energy density dimension E/L:"];
Print["[S7] [\[Alpha]]=[\[Beta]]=[\[Mu]]=E L/F^2"]; 
Print["[S7] [\[Lambda]\[Rho]]=[\[Lambda]r]=E/(L F^4), [
\[Lambda]\[Sigma]]=E/(L F^2), [\[Lambda]c]=E/(L F^4)"];
Print["[S7] The linear coupling \[Sigma] (\[Rho]-v\[Rho]) has 
dimension E/L, so [\[Sigma]][\[Rho]]=F^2 must match E/L."];
Print["[S7] This can be implemented either by treating field 
units as derived or by nondimensionalizing the fields."];

kinkWidth=FullSimplify[Sqrt[\[Alpha]/\[Lambda]\[Rho]]/(Sqrt[2] v\[Rho]),Assumptions->$Assumptions];
kinkEnergy=FullSimplify[(4 Sqrt[2] v\[Rho]^3 Sqrt[\[Alpha] \[Lambda]\[Rho]])/3,Assumptions->$Assumptions];

Print["[S7] One-field kink width scale = ",kinkWidth];
Print["[S7] One-field kink energy = ",kinkEnergy];

(* --------------------------- Section 8 -------------------------------- *)
(* Static 1D energy and Euler-Lagrange equations                          *)
(* --------------------------------------------------------------------- *)

ClearAll[\[Rho]n,\[Sigma]n,rn];

staticEnergyDensity[\[Rho]x_,\[Sigma]x_,rx_]:=FullSimplify[
  (\[Alpha]/2) D[\[Rho]x,x]^2+
  (\[Beta]/2) D[\[Sigma]x,x]^2+
  (\[Mu]/2) D[rx,x]^2+
  potential[\[Rho]x,\[Sigma]x,rx]-vacuumValue,
  Assumptions->$Assumptions
];

\[Rho]x=\[Rho]n[x];
\[Sigma]x=\[Sigma]n[x];
rx=rn[x];

energyDensity1D=staticEnergyDensity[\[Rho]x,\[Sigma]x,rx];

staticLagrangian=FullSimplify[-energyDensity1D,Assumptions->$Assumptions];

staticEuler=FullSimplify[
  Thread[
    {
      D[staticLagrangian,\[Rho]x]-D[D[staticLagrangian,D[\[Rho]x,x]],x],
      D[staticLagrangian,\[Sigma]x]-D[D[staticLagrangian,D[\[Sigma]x,x]],x],
      D[staticLagrangian,rx]-D[D[staticLagrangian,D[rx,x]],x]
    }==0
  ],
  Assumptions->$Assumptions
];

Print["[S8] Static energy density = ",energyDensity1D];
Print["[S8] Static Euler-Lagrange equations = ",staticEuler];

(* --------------------------- Section 9 -------------------------------- *)
(* Exact one-field kink consistency check                                 *)
(* --------------------------------------------------------------------- *)

kinkProfile[x_]:=v\[Rho] Tanh[v\[Rho] Sqrt[2 \[Lambda]\[Rho]/\[Alpha]] x];

kinkEquationCheck=FullSimplify[
  \[Alpha] D[kinkProfile[x],{x,2}]==D[\[Lambda]\[Rho] (\[Rho]^2-v\[Rho]^2)^2,\[Rho]] /. \[Rho]->kinkProfile[x],
  Assumptions->$Assumptions
];

kinkEnergyIntegral=FullSimplify[
  Integrate[
    (\[Alpha]/2) D[kinkProfile[x],x]^2+\[Lambda]\[Rho] (kinkProfile[x]^2-v\[Rho]^2)^2,
    {x,-Infinity,Infinity},
    Assumptions->$Assumptions
  ],
  Assumptions->$Assumptions
];

Print["[S9] One-field kink solves reduced equation: ",kinkEquationCheck];
Print["[S9] One-field kink energy = ",kinkEnergyIntegral];

(* --------------------------- Section 10 ------------------------------- *)
(* Sample parameter regime for numerical wall search                      *)
(* --------------------------------------------------------------------- *)

sampleParams={
  \[Alpha]->1,\[Beta]->1,\[Mu]->1,
  \[Lambda]\[Rho]->1,\[Lambda]r->1,\[Lambda]\[Sigma]->0,\[Lambda]c->1,
  v\[Rho]->1,vr->1/4
};

sampleHessian=FullSimplify[hessianVac /. sampleParams];
sampleEigen=N[Eigenvalues[sampleHessian]];
sampleQRoots=FullSimplify[qRoots /. sampleParams];

Print["[S10] Sample parameter set = ",sampleParams];
Print["[S10] Sample vacuum Hessian = ",MatrixForm[sampleHessian]];
Print["[S10] Sample vacuum eigenvalues = ",sampleEigen];
Print["[S10] Sample q-roots = ",sampleQRoots];

(* --------------------------- Section 11 ------------------------------- *)
(* Domain-wall boundary conditions                                        *)
(* --------------------------------------------------------------------- *)

l=12;

sampleEqs=FullSimplify[staticEuler /. sampleParams,Assumptions->$Assumptions];

wallBCs={
  \[Rho]n[-l]==-1,
  \[Rho]n[l]==1,
  \[Sigma]n[-l]==0,
  \[Sigma]n[l]==0,
  rn[-l]==0,
  rn[l]==0
};

Print["[S11] Domain-wall equations = ",sampleEqs];
Print["[S11] Domain-wall boundary conditions = ",wallBCs];

(* --------------------------- Section 12 ------------------------------- *)
(* Numerical domain-wall solve                                            *)
(* --------------------------------------------------------------------- *)

wallSolution=Quiet@Check[
  NDSolveValue[
    Join[sampleEqs,wallBCs],
    {\[Rho]n,\[Sigma]n,rn},
    {x,-l,l},
    Method->{"BoundaryValues"->{"FiniteDifference","ImplicitSolver"->"Newton"}},
    WorkingPrecision->50,
    AccuracyGoal->20,
    PrecisionGoal->20,
    MaxSteps->Infinity
  ],
  $Failed
];

Print["[S12] Domain-wall solution obtained? ",wallSolution=!=$Failed];

(* --------------------------- Section 13 ------------------------------- *)
(* Energy and profile diagnostics                                         *)
(* --------------------------------------------------------------------- *)

wallEnergy=If[
  wallSolution===$Failed,
  Missing["NoSolution"],
  Quiet@Check[
    NIntegrate[
      Evaluate[
        energyDensity1D /. sampleParams /. {
          \[Rho]n[x]->wallSolution[[1]][x],
          \[Sigma]n[x]->wallSolution[[2]][x],
          rn[x]->wallSolution[[3]][x]
        }
      ],
      {x,-l,l},
      WorkingPrecision->50,
      AccuracyGoal->20,
      PrecisionGoal->20,
      Method->"GlobalAdaptive"
    ],
    Missing["EnergyFailed"]
  ]
];

wallPlots=If[
  wallSolution===$Failed,
  Missing["NoPlots"],
  Plot[
    Evaluate[{wallSolution[[1]][x],wallSolution[[2]][x],wallSolution[[3]][x]}],
    {x,-l,l},
    PlotLegends->{"\[Rho](x)","\[Sigma](x)","r(x)"},
    PlotRange->All,
    ImageSize->Large
  ]
];

Print["[S13] Domain-wall energy = ",wallEnergy];
Print["[S13] Domain-wall profile plot object = ",wallPlots];

(* --------------------------- Section 14 ------------------------------- *)
(* Comparison with exact one-field kink limit                             *)
(* --------------------------------------------------------------------- *)

kinkPlot=Plot[
  Evaluate[kinkProfile[x] /. sampleParams],
  {x,-l,l},
  PlotStyle->Thick,
  PlotRange->All,
  ImageSize->Large
];

comparisonPlot=If[
  wallSolution===$Failed,
  Missing["NoComparisonPlot"],
  Plot[
    Evaluate[{wallSolution[[1]][x],kinkProfile[x] /. sampleParams}],
    {x,-l,l},
    PlotLegends->{"full \[Rho](x)","one-field kink"},
    PlotRange->All,
    ImageSize->Large
  ]
];

Print["[S14] Exact one-field kink plot object = ",kinkPlot];
Print["[S14] Full-vs-reduced comparison plot = ",comparisonPlot];

(* --------------------------- Section 15 ------------------------------- *)
(* Computed summary                                                       *)
(* --------------------------------------------------------------------- *)

summary=<|
  "VacuumGradient"->stationaryCheck,
  "VacuumValue"->vacuumValue,
  "VacuumHessian"->hessianVac,
  "VacuumEigenvalues"->eigenVac,
  "QuadraticLagrangian"->quadLag,
  "QuadraticEuler"->quadEuler,
  "StiffnessDeterminant"->detK,
  "qRoots"->qRoots,
  "KinkWidthScale"->kinkWidth,
  "KinkEnergy"->kinkEnergyIntegral,
  "SampleVacuumEigenvalues"->sampleEigen,
  "SampleqRoots"->sampleQRoots,
  "DomainWallSolvedQ"->(wallSolution=!=$Failed),
  "DomainWallEnergy"->wallEnergy
|>;

Print["[S15] Summary = ",summary];

(* --------------------------- Section 16 ------------------------------- *)
(* Final interpretation                                                   *)
(* --------------------------------------------------------------------- *)

Print["[P5B] The stabilized theory has a genuine stationary 
vacuum at {v\[Rho],0,0}. "];
Print["[P5B] The local fluctuation spectrum is determined by 
the exact Hessian-derived stiffness matrix. "];
Print["[P5B] The natural nonlinear static object for opposite 
vacua is a domain wall. "];
Print["[P5B] The one-field kink remains an exact benchmark 
solution in the reduced \[Rho]-sector. "];
Print["[P5B] The full coupled wall must be judged by the 
numerical boundary-value solve and its finite energy."];
