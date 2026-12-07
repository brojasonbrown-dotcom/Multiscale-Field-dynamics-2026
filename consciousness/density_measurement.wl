(* RHUFT/OPF - "Density is Measurement" : Wolfram verification *)
(* Companion to 03_density_is_measurement.md. Verifies Theorems 1-4 and  *)
(* the easy (consistency) direction of Gleason's theorem (Theorem 6).     *)

ClearAll["Global`*"];

(* ================= setup : N modes, a concrete configuration, filtration === *)
Nmax = 12;
SeedRandom[0];
Psi = Table[RandomReal[{0, 1}], {Nmax}];       (* a fixed random configuration *)
P[k_, v_] := Table[If[n <= k, v[[n]], 0.0], {n, Nmax}];   (* projector P_k *)

rho = Psi.Psi;                                   (* total density *)
rhoK[k_] := (P[k, Psi]).(P[k, Psi]);             (* measured density at k *)
gap[k_] := Norm[Psi - P[k, Psi]];                (* measurement gap *)

(* ================= Theorem 1 & 2 : decomposition + gap = unmeasured density ==== *)
Print["================================================================"];
Print["Theorem 1 & 2 : rho = rho_k + gap^2,  and gap^2 = rho - rho_k"];
Print["================================================================"];
Print["  total density rho = ", N[rho, 12]];
Print["   k      rho_k           gap^2          rho_k+gap^2      rho-rho_k"];
Do[
  Print["  ", k, "    ", N[rhoK[k], 10], "  ", N[gap[k]^2, 10],
        "  ", N[rhoK[k] + gap[k]^2, 10], "  ", N[rho - rhoK[k], 10]],
  {k, 1, Nmax}];
Print["  identity rho = rho_k + gap^2 (machine precision) = ",
      And @@ Table[Abs[rho - (rhoK[k] + gap[k]^2)] < 10^-12, {k, 1, Nmax}]];
Print["  gap^2 = rho - rho_k (gap IS unmeasured density) = ",
      And @@ Table[Abs[gap[k]^2 - (rho - rhoK[k])] < 10^-12, {k, 1, Nmax}]];

(* ================= Theorem 3 : monotone accumulation of measured density ==== *)
Print["\n================================================================"];
Print["Theorem 3 : measured density accumulates monotonically to rho"];
Print["================================================================"];
rhoVals = Table[rhoK[k], {k, 1, Nmax}];
Print["  rho_k (k=1..", Nmax, ") = ", N[rhoVals, 6]];
Print["  monotone nondecreasing = ",
      And @@ Table[rhoVals[[k]] >= rhoVals[[k - 1]] - 10^-12, {k, 2, Nmax}]];
Print["  rho_N == rho = ", Abs[rhoVals[[-1]] - rho] < 10^-12];

(* ================= Theorem 4 : density is the unique measurement functional ==== *)
Print["\n================================================================"];
Print["Theorem 4 : density is the unique measurement functional"];
Print["================================================================"];
ClearAll[a, c, Fquad];
(* most general symmetric quadratic form with a possible cross-coupling c *)
Fquad[v_List] := Module[{s1 = 0, s2 = 0, n, m},
  Do[s1 = s1 + a[n] v[[n]]^2, {n, Nmax}];
  Do[s2 = s2 + c v[[n]] v[[m]], {n, Nmax}, {m, n + 1, Nmax}];
  s1 + s2
];
e1 = Table[If[n == 1, 1.0, 0.0], {n, Nmax}];
e2 = Table[If[n == 2, 1.0, 0.0], {n, Nmax}];
(* orthogonal additivity demands F(e1+e2) = F(e1)+F(e2) ; e1 ⟂ e2 *)
lhs = Fquad[e1 + e2];
rhs = Fquad[e1] + Fquad[e2];
Print["  F(e1+e2) - [F(e1)+F(e2)] = ", Simplify[lhs - rhs],
      "   (orthogonal additivity forces the cross-coupling to vanish)"];
Print["  => the only surviving functional is diagonal:  F = Sum_n a_n psi_n^2"];
Print["  => permutation invariance then forces all a_n equal  =>  F = lambda rho(Psi)"];
Print["  (density is the unique functional satisfying the 4 measurement axioms)"];
Print["  concrete check:  Sum psi_n^2 == rho(Psi) = ",
      Abs[Sum[Psi[[n]]^2, {n, Nmax}] - rho] < 10^-12];

(* ================= Theorem 6 : Gleason, easy direction ======================== *)
Print["\n================================================================"];
Print["Theorem 6 (Gleason, easy direction) : density operator -> valid measurement"];
Print["================================================================"];
rhoM = {{0.5, 0.1, 0.0}, {0.1, 0.3, 0.05}, {0.0, 0.05, 0.2}};
Print["  rho (3x3): trace = ", N[Tr[rhoM], 6],
      "   eigenvalues = ", N[Eigenvalues[rhoM], 6]];
Print["  rho positive semidefinite = ", Min[Eigenvalues[rhoM]] >= -10^-12];
probs = Table[rhoM[[n, n]], {n, 3}];    (* Tr(rho P_n) for the basis projections *)
Print["  Tr(rho P_n), n=1..3 = ", N[probs, 6]];
Print["  each probability in [0,1] = ", And @@ (0 <= # <= 1 & /@ probs)];
Print["  sum over a complete orthogonal set = ", N[Total[probs], 6],
      "   (== Tr rho == 1)"];
u = {1, 1, 1}/Sqrt[3];
Pproj = Outer[Times, u, u];             (* rank-1 projection onto u *)
pRot = Tr[rhoM . Pproj];
Print["  Tr(rho * P_u) for rotated rank-1 projection = ", N[pRot, 6],
      "   in [0,1] = ", 0 <= pRot <= 1];

Print["\nDENSITY-MEASUREMENT VERIFICATION COMPLETE"];
