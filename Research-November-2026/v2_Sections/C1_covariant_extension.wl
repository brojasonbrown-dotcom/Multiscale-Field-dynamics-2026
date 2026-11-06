(* ===================================================================== *)
(* OPF Prediction Test 7 -- CORRECTED & COMPLETE                          *)
(* Covariant geometric extension: effective metric coupling (fixed bg)    *)
(* ===================================================================== *)

ClearAll["Global`*"];
$Assumptions = And[Element[{t,x,y,z,c,\[Alpha],m,\[CapitalPhi]},Reals], c>0,\[Alpha]>0,m>0];
coords={t,x,y,z}; sc={x,y,z};

(* ---- weak-field metric: g_mu nu = eta_mu nu + h_mu nu ---------------- *)
(* Newtonian potential Phi:  g_00 = 1 + 2 Phi/c^2  (in x^0=ct convention) *)
ClearAll[\[Phi]];
\[Phi]f=\[Phi][t,x,y,z]; (* scalar field *)
(* background scalar potential Phi_bg as the metric perturbation *)
ClearAll[bgPhi];
h00 = 2 bgPhi[x,y,z]/c^2;
g00 = 1 + h00;
gii = -1; (* spatial components of g_mu nu in weak field *)

(* metric determinant and inverse (weak field) *)
detg = g00 * gii^3;
ginv00 = 1/g00;
ginvii = 1/gii;

(* ---- covariant d'Alembertian on this fixed background ---------------- *)
(* Box_g phi = (1/sqrt(-g)) d_mu ( sqrt(-g) g^mu nu d_nu phi )           *)
covBox = (1/Sqrt[-detg]) ( D[Sqrt[-detg] ginv00 D[\[Phi]f,t]/c^2, t] + Total[D[Sqrt[-detg] ginvii D[\[Phi]f,#],#]& /@ sc] );
Print["[7] covariant Box on weak-field background = ", Expand[covBox]];

(* ---- flat-space limit must recover Box = (1/c^2)d_t^2 - nabla^2 -------- *)
flatBox = (1/c^2) D[\[Phi]f,{t,2}] - Total[D[\[Phi]f,{#,2}]& /@ sc];
flatLimitOK = FullSimplify[ (covBox /. {bgPhi[x,y,z]->0, Derivative[__][bgPhi][x,y,z]->0}) - flatBox, Assumptions->$Assumptions ] === 0;
Print["[7] flat limit recovers Box (exact): ", flatLimitOK];

(* ---- covariant EOM: alpha Box_g phi + dV/dphi = 0 --------------------- *)
(* leading O(Phi) correction to the EOM from the background metric        *)
correction = FullSimplify[Series[covBox, {bgPhi[x,y,z],0,1}] // Normal, Assumptions->$Assumptions];
Print["[7] O(Phi) covariant correction = ", correction - flatBox];

Print["[T7-CORRECTED] Covariant extension reduces to flat space when the background metric -> eta; geometry enters as an effective metric."];
