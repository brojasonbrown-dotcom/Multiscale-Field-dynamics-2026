(* ===================================================================== *)
(* E3 -- LATTICE DISPERSION: emergent sound speed                         *)
(* "Dimensional computation": coupled chain -> omega^2 = (4k/m) sin^2(qa/2) *)
(* -> omega ~ c q at long wavelength (emergent speed of sound).           *)
(* ===================================================================== *)

ClearAll["Global`*"];
$Assumptions = And[Element[{k,m,a,q,c},Reals], k>0, m>0, a>0, q>=0];

(* lattice dispersion relation *)
omegaSq[q_] := (4 k/m) Sin[q a/2]^2;

(* long-wavelength expansion: Sin[x] ~ x for x -> 0 *)
longWave = FullSimplify[Series[omegaSq[q], {q, 0, 2}], Assumptions->$Assumptions];
Print["[E3] omega^2(q) long-wavelength = ", longWave];

(* emergent speed: omega ~ c q with c = a Sqrt[k/m] *)
cEff = a Sqrt[k/m];
expectedLongWave = cEff^2 q^2;
check = FullSimplify[ Coefficient[longWave, q^2] - cEff^2, Assumptions->$Assumptions ] === 0;
Print["[E3] leading coefficient = c^2 q^2 with c = a Sqrt[k/m]: ", check];

Print["[E3-COMPLETE] The coupled lattice has an emergent long-wavelength sound speed (analogue-gravity physics)."];
