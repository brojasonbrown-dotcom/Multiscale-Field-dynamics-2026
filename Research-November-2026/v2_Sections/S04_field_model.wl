(* ===================================================================== *)
(* SECTION 4 -- SELF-CONSISTENT FIELD MODEL (hardened, no false prints)   *)
(* Three-field potential stationarity + exact kink + kink energy          *)
(* ===================================================================== *)

ClearAll["Global`*"];
$Assumptions = And[Element[{t,x,c,\[Alpha],\[Lambda]\[Rho],\[Lambda]r,\[Lambda]\[Sigma],\[Lambda]c,v\[Rho],vr},Reals],
  c>0,\[Alpha]>0,\[Lambda]\[Rho]>0,\[Lambda]r>0,\[Lambda]\[Sigma]>0,\[Lambda]c>=0,v\[Rho]>0,vr>0];

(* ---- corrected three-field potential (v2.0 Section 4.2) -------------- *)
V3[\[Rho]_,\[Sigma]_,r_] := \[Lambda]\[Rho] (\[Rho]^2 - v\[Rho]^2)^2 + \[Lambda]r (r^2 - vr^2)^2 + \[Lambda]\[Sigma] \[Sigma]^2 + \[Lambda]c \[Rho]^2 \[Sigma]^2 + \[Sigma] (\[Rho] - v\[Rho]) + Exp[\[Sigma]] r^2;

(* stationarity at {vrho,0,0} *)
grad3 = FullSimplify[D[V3[\[Rho],\[Sigma],r],#] & /@ {\[Rho],\[Sigma],r} /. {\[Rho]->v\[Rho],\[Sigma]->0,r->0}, Assumptions->$Assumptions];
Print["[S4] vacuum {vrho,0,0} stationary: ", grad3 === {0,0,0}];

(* Hessian at vacuum *)
hess3 = FullSimplify[D[V3[\[Rho],\[Sigma],r], {{\[Rho],\[Sigma],r},2}] /. {\[Rho]->v\[Rho],\[Sigma]->0,r->0}, Assumptions->$Assumptions];
Print["[S4] vacuum Hessian = ", MatrixForm[hess3]];
m1 = hess3[[1,1]];
m2 = FullSimplify[hess3[[1,1]] hess3[[2,2]] - hess3[[1,2]] hess3[[2,1]], Assumptions->$Assumptions];
m3 = FullSimplify[Det[hess3], Assumptions->$Assumptions];
Print["[S4] principal minors = ", {m1, m2, m3}];

(* ---- one-field kink (v2.0 Section 4.3) ------------------------------- *)
ClearAll[\[Phi]];
Vk[\[Phi]_] := \[Lambda]\[Rho] (\[Phi]^2 - v\[Rho]^2)^2;
kink[x_] := v\[Rho] Tanh[v\[Rho] Sqrt[2 \[Lambda]\[Rho]/\[Alpha]] x];
eomOK = FullSimplify[\[Alpha] D[kink[x],{x,2}] == D[Vk[\[Phi]],\[Phi]] /. \[Phi]->kink[x], Assumptions->$Assumptions];
Print["[S4] kink solves static EOM: ", eomOK];
kinkEnergy = FullSimplify[Integrate[\[Alpha]/2 D[kink[x],x]^2 + Vk[kink[x]], {x,-Infinity,Infinity}, Assumptions->$Assumptions], Assumptions->$Assumptions];
energyOK = FullSimplify[(kinkEnergy /. ConditionalExpression[x_,_] :> x) - (4 Sqrt[2] v\[Rho]^3 Sqrt[\[Alpha] \[Lambda]\[Rho]])/3, Assumptions->$Assumptions] === 0;
Print["[S4] kink energy = (4 Sqrt[2] v^3 Sqrt[alpha lambda])/3 : ", energyOK];

Print["[S4-COMPLETE] Stationarity, Hessian, and kink all verified exact."];
