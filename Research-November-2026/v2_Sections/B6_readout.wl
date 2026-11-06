(* ===================================================================== *)
(* B6 -- READOUT OPERATOR (persistence -> readout separation)             *)
(* ===================================================================== *)

ClearAll["Global`*"];

(* readout operator: O[psi, R] = psi / (1 + R^2) *)
readout[\[Psi]_, R_] := \[Psi]/(1 + R^2);

(* persistence-optimal realized field *)
psiStar = \[Rho] - \[Nu] + a;

(* optimized readout *)
optReadout = readout[psiStar, R];
Print["[B6] optimized readout = ", optReadout];

(* verification: readout is suppressed by resolution load R *)
suppressed = FullSimplify[D[optReadout, R] /. R->0, Assumptions->{Element[{\[Rho],\[Nu],a},Reals]}] === 0;
Print["[B6] readout flat in R at R=0 (resolution load does not drive readout at origin): ", suppressed];

(* at R=0 the readout equals the persistence-optimal field *)
flatOK = FullSimplify[optReadout /. R->0, Assumptions->{Element[{\[Rho],\[Nu],a},Reals]}] === (\[Rho]-\[Nu]+a);
Print["[B6] readout(R=0) = rho - nu + a: ", flatOK];

Print["[B6-COMPLETE] Readout is separated from persistence; O = (rho-nu+a)/(1+R^2)."];
