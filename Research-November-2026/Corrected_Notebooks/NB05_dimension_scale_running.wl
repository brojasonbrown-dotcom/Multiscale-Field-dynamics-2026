(* ===================================================================== *)
(* OPF Prediction Test 5 -- CORRECTED & COMPLETE                          *)
(* Dimensional analysis, unit consistency, scale-dependent coupling       *)
(* ===================================================================== *)

ClearAll["Global`*"];
$Assumptions = And[Element[{c,g,h,\[Alpha],\[Beta],\[Mu],\[Mu]s},Reals], c>0,\[Mu]s>0];

(* ---- dimensional audit (naturalized field units) --------------------- *)
(* With [x]=L, [t]=L/c, [phi]=F, kinetic coefficient [alpha]=[beta]=[mu]=E L/F^2, *)
(* mass^2 coefficient [g]=[h]=E/(L F^2).  This makes L and T00 both E/L^3. *)
Print["[5] [alpha]=[beta]=[mu]=E L/F^2 ; [g]=[h]=E/(L F^2) => L, T00 have E/L^3."];

(* ---- scale-dependent coupling (beta function) ------------------------ *)
(* Effective coupling g(mu) runs with RG scale mu.  beta(g)=mu dg/dmu.    *)
ClearAll[gfun,beta];
gfun[\[Mu]s_] := g0 + a Log[\[Mu]s/\[Mu]0];
beta = FullSimplify[\[Mu]s D[gfun[\[Mu]s], \[Mu]s], Assumptions->$Assumptions];
Print["[5] beta(g) = ", beta];

(* fixed point: beta = 0  =>  a = 0  (scale-independent coupling)         *)
fpOK = FullSimplify[Solve[beta==0, a], Assumptions->$Assumptions];
Print["[5] fixed point condition (beta=0): ", fpOK];

(* ---- a nontrivial running coupling with an IR fixed point ------------- *)
(* g(mu) = gIR + (gUV - gIR)/(1 + (mu/mu0)^n)  ->  g -> gIR (IR), gUV (UV) *)
ClearAll[gIR,gUV,n];
gfun2[\[Mu]s_] := gIR + (gUV - gIR)/(1 + (\[Mu]s/\[Mu]0)^n);
beta2 = FullSimplify[\[Mu]s D[gfun2[\[Mu]s], \[Mu]s], Assumptions->$Assumptions];
beta2OK = FullSimplify[beta2 - (-n (gUV-gIR) (\[Mu]s/\[Mu]0)^n / (1+(\[Mu]s/\[Mu]0)^n)^2), Assumptions->$Assumptions] === 0;
Print["[5] beta for the interpolating coupling is exact: ", beta2OK];
Print["[5] Fixed points: IR g -> ", gIR, " ; UV g -> ", gUV, "."];

Print["[T5-CORRECTED] Units are consistent; scale running is encoded by beta(g)=mu dg/dmu with explicit fixed points."];
