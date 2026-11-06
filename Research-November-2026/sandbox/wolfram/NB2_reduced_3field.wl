(* Auto-extracted verbatim from: 2-Energy and linear stability.nb *)

(* OPF Prediction Test 2  --  Corrected Energy Functional, Canonical Structure, and Linear Stability Audit *)

(* Section 1 : kernel setup *)
ClearAll["Global`*"];

$Assumptions=And[
  Element[{t,x,y,z,c,\[Alpha],\[Beta],\[Mu],\[CurlyEpsilon],kx,ky,kz,k2,\[Omega],q},Reals],
  c>0,\[Alpha]>0,\[Beta]>0,\[Mu]>0,k2>=0
];

coords={t,x,y,z};
spatialCoords={x,y,z};

laplacian3[f_]:=Total[D[f,{#,2}] & /@ spatialCoords];

gradSq[f_]:=(1/c^2) D[f,t]^2-Total[D[f,#]^2 & /@ spatialCoords];

box[f_]:=(1/c^2) D[f,{t,2}]-laplacian3[f];

planeWave=Exp[I (kx x+ky y+kz z-\[Omega] t)];
planeWaveRules={
  box[a_. planeWave]:>(k2-\[Omega]^2/c^2) a planeWave,
  kx^2+ky^2+kz^2->k2
};
qRule=q->(\[Omega]^2/c^2-k2);

Print["[S1] Setup complete."];

(* Section 2 : corrected positive-energy Lagrangian *)
\[Rho]f=\[Rho][t,x,y,z];
\[Chi]f=\[Chi][t,x,y,z];
rf=r[t,x,y,z];

lagrangianA=
  (\[Alpha]/2) gradSq[\[Rho]f]+
  (\[Beta]/2) gradSq[\[Chi]f]+
  (\[Mu]/2) gradSq[rf]-
  (\[Rho]f Log[\[Chi]f]+\[Chi]f rf^2);

Print["[S2] L = ",TraditionalForm[lagrangianA]];

(* Section 3 : canonical momenta *)
\[Pi]\[Rho]=FullSimplify[D[lagrangianA,D[\[Rho]f,t]]];
\[Pi]\[Chi]=FullSimplify[D[lagrangianA,D[\[Chi]f,t]]];
\[Pi]r=FullSimplify[D[lagrangianA,D[rf,t]]];

Print["[S3] \[Pi]\[Rho] = ",\[Pi]\[Rho]];
Print["[S3] \[Pi]\[Chi] = ",\[Pi]\[Chi]];
Print["[S3] \[Pi]r = ",\[Pi]r];

(* Section 4 : canonical Hamiltonian density *)
hamiltonianDensity=FullSimplify[
  \[Pi]\[Rho] D[\[Rho]f,t]+\[Pi]\[Chi] D[\[Chi]f,t]+\[Pi]r D[rf,t]-lagrangianA
];

Print["[S4] H = ",TraditionalForm[Expand[hamiltonianDensity]]];

(* Section 5 : sign-convention correlation *)
lagrangianOld=
  (\[Rho]f Log[\[Chi]f]+\[Chi]f rf^2)-
  (\[Alpha]/2) gradSq[\[Rho]f]-
  (\[Beta]/2) gradSq[\[Chi]f]-
  (\[Mu]/2) gradSq[rf];

Print["[S5] L_new == -L_old : ",FullSimplify[lagrangianA==-lagrangianOld]];

(* Section 6 : vacuum energy *)
vacuumRules={
  \[Rho]f->0,\[Chi]f->1,rf->0,
  D[\[Rho]f,t]->0,D[\[Chi]f,t]->0,D[rf,t]->0,
  D[\[Rho]f,x]->0,D[\[Rho]f,y]->0,D[\[Rho]f,z]->0,
  D[\[Chi]f,x]->0,D[\[Chi]f,y]->0,D[\[Chi]f,z]->0,
  D[rf,x]->0,D[rf,y]->0,D[rf,z]->0
};

Print["[S6] L_vac = ",FullSimplify[lagrangianA /. vacuumRules]];
Print["[S6] H_vac = ",FullSimplify[hamiltonianDensity /. vacuumRules]];

(* Section 7 : correct quadratic expansion around vacuum *)
ClearAll[u,v,w];
uf=u[t,x,y,z];
vf=v[t,x,y,z];
wf=w[t,x,y,z];

quadLag=FullSimplify[
  Coefficient[
    Normal @ Series[
      lagrangianA /. {
        \[Rho][t,x,y,z]:>\[CurlyEpsilon] uf,
        \[Chi][t,x,y,z]:>1+\[CurlyEpsilon] vf,
        r[t,x,y,z]:>\[CurlyEpsilon] wf,
        Derivative[a_,b_,c_,d_][\[Rho]][t,x,y,z]:>\[CurlyEpsilon] Derivative[a,b,c,d][u][t,x,y,z],
        Derivative[a_,b_,c_,d_][\[Chi]][t,x,y,z]:>\[CurlyEpsilon] Derivative[a,b,c,d][v][t,x,y,z],
        Derivative[a_,b_,c_,d_][r][t,x,y,z]:>\[CurlyEpsilon] Derivative[a,b,c,d][w][t,x,y,z]
      },
      {\[CurlyEpsilon],0,2}
    ],
    \[CurlyEpsilon],2
  ]
];

quadHam=FullSimplify[
  Coefficient[
    Normal @ Series[
      hamiltonianDensity /. {
        \[Rho][t,x,y,z]:>\[CurlyEpsilon] uf,
        \[Chi][t,x,y,z]:>1+\[CurlyEpsilon] vf,
        r[t,x,y,z]:>\[CurlyEpsilon] wf,
        Derivative[a_,b_,c_,d_][\[Rho]][t,x,y,z]:>\[CurlyEpsilon] Derivative[a,b,c,d][u][t,x,y,z],
        Derivative[a_,b_,c_,d_][\[Chi]][t,x,y,z]:>\[CurlyEpsilon] Derivative[a,b,c,d][v][t,x,y,z],
        Derivative[a_,b_,c_,d_][r][t,x,y,z]:>\[CurlyEpsilon] Derivative[a,b,c,d][w][t,x,y,z]
      },
      {\[CurlyEpsilon],0,2}
    ],
    \[CurlyEpsilon],2
  ]
];

Print["[S7] L^(2) = ",quadLag];
Print["[S7] H^(2) = ",quadHam];

(* Section 8 : vacuum Hessian of the potential *)
ClearAll[\[Rho]sym,\[Chi]sym,rsym];
potentialV=\[Rho]sym Log[\[Chi]sym]+\[Chi]sym rsym^2;

hessianLocal=FullSimplify[
  D[potentialV,{{\[Rho]sym,\[Chi]sym,rsym},2}],
  Assumptions->\[Chi]sym>0
];

hessianVacuum=FullSimplify[hessianLocal /. {\[Rho]sym->0,\[Chi]sym->1,rsym->0}];

Print["[S8] Hessian V @ vacuum = ",MatrixForm[hessianVacuum]];
Print["[S8] eigenvalues = ",Eigenvalues[hessianVacuum]];

(* Section 9 : linearized Euler\[Dash]Lagrange equations *)
eulerOperator[lag_,field_]:=FullSimplify[
  D[lag,field]-Total[D[D[lag,D[field,#]],#] & /@ coords],
  Assumptions->$Assumptions
];

quadEuler={
  eulerOperator[quadLag,uf],
  eulerOperator[quadLag,vf],
  eulerOperator[quadLag,wf]
};

expectedQuadEuler={
  \[Alpha] box[uf]+vf,
  \[Beta] box[vf]+uf,
  \[Mu] box[wf]+2 wf
};

Print["[S9] quadratic EL equations = ",quadEuler];
Print["[S9] expected equations      = ",expectedQuadEuler];
Print["[S9] agreement check         = ",FullSimplify[Thread[quadEuler==expectedQuadEuler]]];

(* Section 10 : stiffness matrix, determinant, and roots *)
KofQ[q_]:={{-\[Alpha] q,1,0},{1,-\[Beta] q,0},{0,0,-\[Mu] q+2}};

detKofQ=FullSimplify[Factor[Det[KofQ[q]]]];
qRoots=FullSimplify[Solve[detKofQ==0,q]];

Print["[S10] K(q) = ",MatrixForm[KofQ[q]]];
Print["[S10] det K(q) = ",detKofQ];
Print["[S10] q-roots = ",qRoots];

(* Section 11 : critical threshold + classification *)
kCrit=FullSimplify[(\[Alpha] \[Beta])^(-1/4)];

Print["[S11] k_crit = ",kCrit];
Print["[S11] q =  2/\[Mu]             : stable massive r-mode
"]; 
Print["[S11] q =  1/Sqrt[\[Alpha] \[Beta]]     : stable mixed 
mode"]; 
Print["[S11] q = -1/Sqrt[\[Alpha] \[Beta]]     : tachyonic / 
SSB branch"]; 

(* Section 12 : interpretation *)
Print["[S12] Hessian eigenvalue -1 indicates one unstable 
local direction in the vacuum potential."];
Print["[S12] The \[Chi]\[Chi] entry vanishes at the vacuum, 
but \[Chi] mixes linearly with \[Rho], so \[Chi] is not an isolated free 
massless mode in the coupled sector."];

(* Section 13 : scale ratios *)
scaleRatio=FullSimplify[(2/\[Mu])/(1/Sqrt[\[Alpha] \[Beta]])];
modeRatio=FullSimplify[Sqrt[\[Alpha]/\[Beta]]];

Print["[S13] R = 2 Sqrt[\[Alpha] \[Beta]]/\[Mu] = ",scaleRatio];
Print["[S13] |v/u| = Sqrt[\[Alpha]/\[Beta]] = ",modeRatio];
