(* ===================================================================== *)
(* A1 -- INSTABILITY OF ZERO (hardened, cross-checked)                    *)
(* Ontology: "nothing" = unmeasured potential; phi=0 is the instability   *)
(* mechanism, not a stable ground state.                                  *)
(*                                                                        *)
(* Prediction: for V = -(mu^2/2) phi^2 + (lambda/4) phi^4, the trivial    *)
(* vacuum phi=0 is a LOCAL MAXIMUM; the field is forced into the           *)
(* nontrivial stable vacua +/- mu/Sqrt[lambda].                           *)
(* ===================================================================== *)

ClearAll["Global`*"];
$Assumptions = And[Element[{\[Phi],\[Mu],\[Lambda]},Reals], \[Mu]>0, \[Lambda]>0];

V[\[Phi]_] := -(\[Mu]^2/2) \[Phi]^2 + (\[Lambda]/4) \[Phi]^4;

(* ===== CROSS-CHECK 1: symbolic classification ========================= *)
dV  = FullSimplify[D[V[\[Phi]], \[Phi]], Assumptions->$Assumptions];
hess = FullSimplify[D[V[\[Phi]], {\[Phi],2}], Assumptions->$Assumptions];

vacua = FullSimplify[Solve[dV==0, \[Phi]], Assumptions->$Assumptions];
Print["[A1] stationary points = ", vacua];

(* classify each stationary point by the sign of V'' *)
hessAt0 = FullSimplify[hess /. \[Phi]->0, Assumptions->$Assumptions];
hessAtPlus  = FullSimplify[hess /. \[Phi]->\[Mu]/Sqrt[\[Lambda]], Assumptions->$Assumptions];
hessAtMinus = FullSimplify[hess /. \[Phi]->-\[Mu]/Sqrt[\[Lambda]], Assumptions->$Assumptions];

unstable0  = FullSimplify[hessAt0 < 0, Assumptions->$Assumptions];
stablePlus = FullSimplify[hessAtPlus > 0, Assumptions->$Assumptions];
stableMinus= FullSimplify[hessAtMinus > 0, Assumptions->$Assumptions];

Print["[A1] V''(0) = ", hessAt0, "  (maximum: ", unstable0, ")"];
Print["[A1] V''(+mu/sqrt(lambda)) = ", hessAtPlus, "  (minimum: ", stablePlus, ")"];
Print["[A1] V''(-mu/sqrt(lambda)) = ", hessAtMinus, "  (minimum: ", stableMinus, ")"];

(* ===== CROSS-CHECK 2: numerical evaluation at mu=1, lambda=1 =========== *)
params = {\[Mu]->1, \[Lambda]->1};
V0 = V[0] /. params;
Vplus = V[1] /. params;
Vminus = V[-1] /. params;
hess0num = hess /. \[Phi]->0 /. params;
hessPlusnum = hess /. \[Phi]->1 /. params;

Print["[A1] numerical (mu=1, lambda=1):"];
Print["    V(0) = ", V0, " ; V(+1) = ", Vplus, " ; V(-1) = ", Vminus, "  (minima < maximum)"];
Print["    V''(0) = ", hess0num, " (negative) ; V''(1) = ", hessPlusnum, " (positive)"];

numCheck = (Vplus < V0) && (Vminus < V0) && (hess0num < 0) && (hessPlusnum > 0);
Print["[A1] numerical cross-check consistent: ", numCheck];

(* ===== energy values at the vacua ===================================== *)
energyVacuum = FullSimplify[V[\[Phi]] /. {\[Phi]->\[Mu]/Sqrt[\[Lambda]]}, Assumptions->$Assumptions];
Print["[A1] energy at stable vacuum = ", energyVacuum, "  (below V(0)=0)"];

(* ===== degenerate boundaries (stated, not run) ========================= *)
Print["[A1] degenerate limits: lambda->0 (unbounded below, invalid) ; mu->0 (minima merge, no breaking)."];

Print["[A1-COMPLETE] phi=0 is a repeller; the field self-selects +/- mu/Sqrt[lambda]."];
