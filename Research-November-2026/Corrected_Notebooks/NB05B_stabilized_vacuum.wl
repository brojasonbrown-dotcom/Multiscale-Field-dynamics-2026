(* ===================================================================== *)
(* OPF Prediction Test 5B -- CORRECTED & COMPLETE                         *)
(* Stabilized vacuum: exact kink benchmark and domain-wall structure      *)
(* ===================================================================== *)

ClearAll["Global`*"];
$Assumptions = And[Element[{t,x,c,\[Alpha],\[Lambda],v},Reals], c>0,\[Alpha]>0,\[Lambda]>0,v>0];

(* ---- one-field quartic (phi^4) sector with two degenerate vacua ------- *)
ClearAll[\[Phi]];
Vk[\[Phi]_] := \[Lambda] (\[Phi]^2 - v^2)^2;

(* exact kink profile and its equation of motion ------------------------ *)
kink[x_] := v Tanh[v Sqrt[2 \[Lambda]/\[Alpha]] x];
eomKink = FullSimplify[
  \[Alpha] D[kink[x],{x,2}] == D[Vk[\[Phi]],\[Phi]] /. \[Phi]->kink[x],
  Assumptions->$Assumptions];
Print["[5B] kink solves the static EOM: ", eomKink];

(* kink energy (exact) -------------------------------------------------- *)
energyDensityK = \[Alpha]/2 D[kink[x],x]^2 + Vk[kink[x]];
kinkEnergy = FullSimplify[
  Integrate[energyDensityK, {x,-Infinity,Infinity}, Assumptions->$Assumptions],
  Assumptions->$Assumptions];
expectedKinkEnergy = (4 Sqrt[2] v^3 Sqrt[\[Alpha] \[Lambda]])/3;
energyOK = FullSimplify[(kinkEnergy /. ConditionalExpression[x_,_] :> x) - expectedKinkEnergy, Assumptions->$Assumptions] === 0;
Print["[5B] kink energy = ", kinkEnergy];
Print["[5B] kink energy equals (4 Sqrt[2] v^3 Sqrt[alpha lambda])/3 : ", energyOK];

Print["[T5B-CORRECTED] Exact phi^4 kink is the benchmark nonlinear object between the two stable vacua."];
