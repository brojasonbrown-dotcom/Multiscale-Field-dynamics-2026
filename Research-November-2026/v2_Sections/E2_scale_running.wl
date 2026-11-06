(* ===================================================================== *)
(* E2 -- SCALE RUNNING: beta(g) = mu dg/dmu, fixed points                 *)
(* Constants are fixed points beta(g)=0 of the scale-running equations.   *)
(* ===================================================================== *)

ClearAll["Global`*"];
$Assumptions = And[Element[{\[Mu],\[Mu]0,g0,a,gIR,gUV,n},Reals], \[Mu]>0,\[Mu]0>0,n>0];

(* simplest running coupling: g(mu) = g0 + a ln(mu/mu0) *)
g1[\[Mu]_] := g0 + a Log[\[Mu]/\[Mu]0];
beta1 = FullSimplify[\[Mu] D[g1[\[Mu]], \[Mu]], Assumptions->$Assumptions];
Print["[E2] beta(g) = mu dg/dmu (log running) = ", beta1];
fp1 = FullSimplify[Solve[beta1==0, a], Assumptions->$Assumptions];
Print["[E2] fixed point (beta=0): ", fp1];

(* interpolating coupling with IR and UV fixed points *)
g2[\[Mu]_] := gIR + (gUV - gIR)/(1 + (\[Mu]/\[Mu]0)^n);
beta2 = FullSimplify[\[Mu] D[g2[\[Mu]], \[Mu]], Assumptions->$Assumptions];
expectedBeta2 = -n (gUV - gIR) (\[Mu]/\[Mu]0)^n / (1 + (\[Mu]/\[Mu]0)^n)^2;
beta2OK = FullSimplify[beta2 - expectedBeta2, Assumptions->$Assumptions] === 0;
Print["[E2] interpolating beta is exact: ", beta2OK];
Print["[E2] IR limit g -> ", Limit[g2[\[Mu]], \[Mu]->0, Assumptions->$Assumptions], " ; UV limit g -> ", Limit[g2[\[Mu]], \[Mu]->Infinity, Assumptions->$Assumptions]];

Print["[E2-COMPLETE] beta(g)=0 defines scale-invariant couplings (the structural meaning of 'constants')."];
