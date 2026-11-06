(* ===================================================================== *)
(* SECTION 5 -- CORRECTED STABILITY FRAMEWORK (hardened)                  *)
(* Five-field cubic eigenvalues + positivity; three-field PD conditions   *)
(* ===================================================================== *)

ClearAll["Global`*"];
$Assumptions = And[Element[{m0,g,h,s},Reals], m0>0, g>=0, h>=0, s>=0];

(* ---- five-field mass matrix (symmetric sector) ------------------------ *)
M = {{m0^2,-g,0,0,-h},{-g,m0^2,0,0,h},{0,0,m0^2,0,0},{0,0,0,m0^2,-s},{-h,h,0,-s,m0^2}};

(* symbolic eigenvalues (one decoupled m0^2, one m0^2-g, three cubic roots) *)
eig = Eigenvalues[M];
Print["[S5] eigenvalues = ", FullSimplify[eig]];

(* exact cubic in y where lambda = m0^2 - y  (v2.0 Section 5.2) ---------- *)
cubic[y_] := y^3 + g y^2 - (s^2 + 2 h^2) y - g s^2;

(* verify the cubic reproduces the three non-trivial eigenvalues --------- *)
(* numeric check at m0=2, g=0.5, h=0.3, s=0.4  (CORRECT roots) ---------- *)
params = {m0->2, g->0.5, h->0.3, s->0.4};
eigNum = N[Sort[Eigenvalues[M /. params]], 12];
yRoots = Sort[y /. NSolve[cubic[y]==0 /. params, y]];
claimNum = Sort[Join[{m0^2 - g /. params, m0^2 /. params}, (m0^2 - y /. params /. Thread[yRoots -> yRoots])]];
(* safer: recompute claim from yRoots directly *)
claimNum = Sort[Join[{2^2 - 0.5, 2^2}, Table[2^2 - yRoots[[i]], {i,1,3}]]];
match = N[eigNum - claimNum, 6];
Print["[S5] CORRECT numeric roots of cubic (y) = ", yRoots];
Print["[S5] actual eigenvalues (sorted) = ", eigNum];
Print["[S5] claim {m0^2-g, m0^2, m0^2-y_i} matches (diff ~0): ", match];

(* symbolic verification: det(M - lambda I) factors into (m0^2-g-lambda)(m0^2-lambda)*cubic(m0^2-lambda) *)
\[Lambda] = \[Lambda]s;
charPoly = FullSimplify[Factor[CharacteristicPolynomial[M, \[Lambda]]], Assumptions->$Assumptions];
expectedChar = (m0^2 - g - \[Lambda]) (m0^2 - \[Lambda]) cubic[m0^2 - \[Lambda]];
charOK = FullSimplify[charPoly - expectedChar, Assumptions->$Assumptions] === 0;
Print["[S5] characteristic polynomial matches cubic form (exact): ", charOK];

(* ---- positivity conditions ------------------------------------------- *)
(* PD iff m0^2 > g AND all three y_i < m0^2 (equivalently all eigenvalues > 0) *)
pd = FullSimplify[Reduce[And @@ Thread[eig > 0], {m0,g,h,s}, Reals], Assumptions->$Assumptions];
Print["[S5] positive-definiteness conditions (exact) = ", pd];

Print["[S5-COMPLETE] Five-field spectrum is {m0^2-g, m0^2, m0^2-y_i} with the cubic; numeric example corrected."];
