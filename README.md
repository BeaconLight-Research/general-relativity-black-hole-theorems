# Certified General Relativity: Six Black-Hole Pillars and Nine Cross-Theorem Fusions

**Author:** Drew Garman (BeaconLight Research / iDirect Ships)

This repository collects fifteen self-contained, Zenodo-archived mathematical relativity manuscripts together with their exact-arithmetic verification scripts and Lean 4.33.1 formalizations. Six manuscripts address core stability, censorship, no-hair, and quasi-local mass problems for classical black-hole spacetimes; nine cross-theorem fusions combine their barriers, variational constructions, and dyadic-interval spectral enclosures across charge, rotation, cosmological constant, spin weights, and higher dimensions.

Every analytical and algebraic claim in this repository is checked by exact integer/rational or dyadic-interval arithmetic (no floating-point sampling or heuristic root-finding in the proof certificates). Eleven of the fifteen Python verifiers depend only on the Python standard library (`python3 -I -S`); three use exact rational algebra via SymPy (`python3 -B`); one (`06-bartnik-dipole-mass`) pairs exact rational algebra with a NumPy RK4 evolution check (`python3 -B`). **Verification Coverage Summary:** **9 of 15** manuscripts (`#1`, `#2`, `#3`, `#10`–`#15`) include Lean 4.33.1 formalizations (`0 sorry`, standard axioms `{propext, Classical.choice, Quot.sound}`): `Lean 4 + Exact Verifier + LaTeX PDF`. The other **6 of 15** manuscripts (`#4`–`#9`) use **`Exact Verifier (Python/C++) + LaTeX PDF (No Lean 4)`**.

---

## Start Here — Human Verification Matrix

Ordered from fastest to audit up to full multi-module Lean 4 + dyadic-interval enclosures:

| # | Paper | Difficulty | Parts Completed | Verification Coverage | Verification Method | Est. Human Audit | Zenodo DOI |
|---|---|---|---|---|---|---|---|
| 6 | [Bartnik Quasi-Local Mass](pillars/06-bartnik-dipole-mass/) | Medium | Full dipole sandwich (improves Miao's upper bound by $Rb^2/18$) | `Exact Verifier (Python/C++) + LaTeX PDF (No Lean 4)` | Rational algebra + NumPy RK4 (`python3 -B`) | ~15 min | [24678348](https://doi.org/10.5281/zenodo.24678348) |
| 7 | [Charged Bartnik Dipole](fusions/07-charged-bartnik-dipole/) | Medium | Full charged dipole sandwich | `Exact Verifier (Python/C++) + LaTeX PDF (No Lean 4)` | Exact stdlib (`python3 -I -S`) | ~15 min | [24679332](https://doi.org/10.5281/zenodo.24679332) |
| 11 | [5D Charged Bartnik Sandwich](fusions/11-5d-charged-bartnik/) | Medium | Exact 5D dipole–quadrupole sandwich & $2/(2-q)$ amplification | `Lean 4 + Exact Verifier + LaTeX PDF` | Lean 4.33.1 (`0 sorry · 0 native_decide`) + `python3 -I -S` (AST-gated) | ~15 min | [24692907](https://doi.org/10.5281/zenodo.24692907) |
| 2 | [Charged Penrose Inequality](pillars/02-penrose-charged-multi-horizon/) | Medium-High | Exact multi-horizon bound $b_N$ + $N=2$ witness | `Lean 4 + Exact Verifier + LaTeX PDF` | Lean 4.33.1 (`leanchecker`) + SymPy | ~20 min | [24678340](https://doi.org/10.5281/zenodo.24678340) |
| 12 | [Higher-Dim Charged Penrose](fusions/12-nd-charged-penrose/) | Medium-High | Exact $b_{N,n} = (2s-1)/s^2$ + $n=3,4,5$ rational witnesses | `Lean 4 + Exact Verifier + LaTeX PDF` | Lean 4.33.1 (20 thms, `0 sorry · 0 native_decide`) + `python3 -I -S` (AST-gated) | ~20 min | [24693536](https://doi.org/10.5281/zenodo.24693536) |
| 4 | [Weak Cosmic Censorship (KN)](pillars/04-wcc-sorce-wald-kerr-newman/) | Medium-High | Sharp Sorce–Wald constant $C_*$ (82 certs) | `Exact Verifier (Python/C++) + LaTeX PDF (No Lean 4)` | Exact SymPy + mutation controls | ~25 min | [24678344](https://doi.org/10.5281/zenodo.24678344) |
| 8 | [5D Myers–Perry WCC](fusions/08-myers-perry-5d-wcc/) | Medium-High | Sharp 5D doubly-spinning constant | `Exact Verifier (Python/C++) + LaTeX PDF (No Lean 4)` | Exact stdlib (`python3 -I -S`) | ~25 min | [24680592](https://doi.org/10.5281/zenodo.24680592) |
| 5 | [Cosmic No-Hair (SdS QNM)](pillars/05-nohair-sds-quadrupole-qnm/) | High | Near-Nariai quadrupole gap $< 2^{-32}$ | `Exact Verifier (Python/C++) + LaTeX PDF (No Lean 4)` | Exact stdlib (`python3 -I -S`) | ~30 min | [24678345](https://doi.org/10.5281/zenodo.24678345) |
| 9 | [Kerr–dS Dipole QNM](fusions/09-kerr-de-sitter-dipole-qnm/) | High | Certified $2^{-48}$ rotational split & damping | `Exact Verifier (Python/C++) + LaTeX PDF (No Lean 4)` | Exact stdlib (`python3 -I -S`) | ~30 min | [24680594](https://doi.org/10.5281/zenodo.24680594) |
| 3 | [Strong Cosmic Censorship (RNdS)](pillars/03-scc-rnds-qnm/) | High | $2^{120}$ dyadic QNM cert across 178 charts | `Lean 4 + Exact Verifier + LaTeX PDF` | Lean 4.33.1 (`leanchecker`) + `python3 -I -S` | ~35 min | [24678343](https://doi.org/10.5281/zenodo.24678343) |
| 10 | [KNdS $\beta=1/2$ Dipole Crossing](fusions/10-knds-scc-dipole-crossing/) | High | Unique transmitted dipole crossing ($2^{-26}$); full higher-spin gap open | `Lean 4 + Exact Verifier + LaTeX PDF` | Lean 4.33.1 (`0 sorry · 0 native_decide`) + `python3 -I -S` (`--alt`, `--mutate`) | ~35 min | [24683510](https://doi.org/10.5281/zenodo.24683510) |
| 13 | [RNdS Spin-$s$ QNM Ordering ($\ell=2$)](fusions/13-rnds-spin-hierarchy/) | High | Strict hierarchy $1/2 < \beta_S < \beta_{\Phi_+} < \beta_{\Phi_-}$ ($\Delta \ge 0.4704$); global gap open | `Lean 4 + Exact Verifier + LaTeX PDF` | Lean 4.33.1 (14 thms, `0 sorry · 0 native_decide`) + `python3 -I -S` (`--alt`, `--mutate`) | ~35 min | [24694512](https://doi.org/10.5281/zenodo.24694512) |
| 14 | [Rotating KdS Spin-$s$ Hierarchy & Zeeman Split](fusions/14-kds-spin-hierarchy/) | High | Coupled 16-mode $(\lambda, \omega)$ isolation ($s \in \{0,\pm 1,\pm 2\}$), STU typo fix, strict ordering & split $[4194047, 4196609]/2^{48}$ | `Lean 4 + Exact Verifier + LaTeX PDF` | Lean 4.33.1 (20 thms, `0 sorry · 0 native_decide`) + `python3 -I -S` (`--alt`, `--mutate`) | ~40 min | [24695236](https://doi.org/10.5281/zenodo.24695236) |
| 15 | [RNdS Coupled $\Phi_\pm$ QNMs & SCC ($\ell=2,3,4$)](fusions/15-rnds-electromagnetic-gravitational-scc/) | High | 36 transmitted modes across 3 charge slices, Slice B $\beta=1/2$ window ($\beta_S < 1/2 < \beta_{\Phi_+} < \beta_{\Phi_-}$), $\ell=2$ overtone inversion, $10^{-5}$ de Sitter ladder | `Lean 4 + Exact Verifier + LaTeX PDF` | Lean 4.33.1 (11 thms, `0 sorry · 0 native_decide`) + `python3 -I -S` (`--alt`, `--mutate`) | ~40 min | Pending |
| 1 | [Kerr Spin-2 Teukolsky $b_*$](pillars/01-kerr-spin2-bstar/) | Very High | Uniform enclosure $150.5725059 < b_* < 150.5725061$ | `Lean 4 + Exact Verifier + LaTeX PDF` | 13 Lean 4.33.1 modules (`0 sorry`) + Python + C++17 | ~45 min | [24669305](https://doi.org/10.5281/zenodo.24669305) |

---

## Quick Verification

Run all fifteen Python verifiers from the repository root:

```bash
bash verify_all.sh
```

- **Pure stdlib verifiers** (`03`, `05`, `07`, `08`, `09`, `10`, `11`, `12`, `13`, `14`, `15`) execute under `python3 -I -S` (isolated mode, no site-packages).
- **Exact symbolic / numerical-check verifiers** (`01`, `02`, `04`, `06`) execute under `python3 -B` and require `sympy` (`01`, `02`, `04`; tested with SymPy 1.14.0) or `numpy` (`06`).
- **Optional Lean 4.33.1 & C++17 checks:** see `pillars/01-kerr-spin2-bstar/verification/check_verifiers.sh`, `pillars/01-kerr-spin2-bstar/verification/check_lean.sh`, `pillars/02-penrose-charged-multi-horizon/AUDIT_BUNDLE.md`, `pillars/03-scc-rnds-qnm/AUDIT_BUNDLE.md`, `fusions/10-knds-scc-dipole-crossing/VERIFY.md`, `fusions/11-5d-charged-bartnik/VERIFY.md`, `fusions/12-nd-charged-penrose/VERIFY.md`, `fusions/13-rnds-spin-hierarchy/VERIFY.md`, `fusions/14-kds-spin-hierarchy/VERIFY.md`, and `fusions/15-rnds-electromagnetic-gravitational-scc/VERIFY.md`.

---

## The Six Core Pillars

| # | Pillar | Certified Result | Zenodo DOI | 1-Line Verification |
|---|---|---|---|---|
| 1 | [Kerr Spin-2 Teukolsky Stability](pillars/01-kerr-spin2-bstar/) | Strict uniform enclosure $150.5725059 < b_* < 150.5725061$ for the radial spin-2 Teukolsky–Starobinsky infimum $b_* = \inf \mathfrak{C}_2$ over all subextremal Kerr parameters and modes; localized to $(\ell,m)=(2,2)$, $c \in (0.7386, 0.7387)$. Includes 13 Lean 4.33.1 modules (`0 sorry`) and dual Python/C++17 verifiers. | [10.5281/zenodo.24669305](https://doi.org/10.5281/zenodo.24669305) | `python3 -B pillars/01-kerr-spin2-bstar/verification/seed/verify_kerr.py` |
| 2 | [Charged Penrose Inequality](pillars/02-penrose-charged-multi-horizon/) | Exact sharp multi-horizon charge-to-area bound $b_N = (2\sqrt{N}-1)/N$ for $N$-horizon Einstein–Maxwell initial data, with Lean 4.33.1 (`leanchecker` PASS) and exact SymPy verification. | [10.5281/zenodo.24678340](https://doi.org/10.5281/zenodo.24678340) | `python3 -B pillars/02-penrose-charged-multi-horizon/verify_penrose.py` |
| 3 | [Strong Cosmic Censorship (RNdS QNM)](pillars/03-scc-rnds-qnm/) | Certified $2^{120}$ dyadic-interval enclosure of a scalar quasinormal mode on near-extremal Reissner–Nordström–de Sitter black holes, with Lean 4.33.1 Neumann-tail formalization. | [10.5281/zenodo.24678343](https://doi.org/10.5281/zenodo.24678343) | `python3 -I -S pillars/03-scc-rnds-qnm/verify.py` |
| 4 | [Weak Cosmic Censorship (Kerr–Newman)](pillars/04-wcc-sorce-wald-kerr-newman/) | Sharp uniform Sorce–Wald second-order comparison constant $C_* = \sqrt{81 + 21\sqrt{21}} / 320$ for changing the Kerr–Newman horizon-area ratio $t = A_-/A_+$, certified via 82 exact rational/algebraic checks. | [10.5281/zenodo.24678344](https://doi.org/10.5281/zenodo.24678344) | `python3 -B pillars/04-wcc-sorce-wald-kerr-newman/verify_wcc.py` |
| 5 | [Cosmic No-Hair (SdS Quadrupole QNM)](pillars/05-nohair-sds-quadrupole-qnm/) | Isolated simple odd-parity gravitational quadrupole ($\ell=2$) resonance near the Schwarzschild–de Sitter Nariai limit ($1 < r_c/r_b \le 17/15$), localized to width $< 2^{-32}$ by a degree-10 polynomial, bounding the radiative spectral gap. | [10.5281/zenodo.24678345](https://doi.org/10.5281/zenodo.24678345) | `python3 -I -S pillars/05-nohair-sds-quadrupole-qnm/verify_nohair.py` |
| 6 | [Bartnik Quasi-Local Mass](pillars/06-bartnik-dipole-mass/) | Exact boundary mass formula for a round quasi-spherical dipole sandwich extension with nonnegative scalar curvature, strictly improving Miao's upper bound by $R b^2 / 18$. | [10.5281/zenodo.24678348](https://doi.org/10.5281/zenodo.24678348) | `python3 -B pillars/06-bartnik-dipole-mass/verify_bartnik.py` |

---

## The Nine Cross-Theorem Fusions

| # | Fusion | Interlocks | Certified Result | Zenodo DOI | 1-Line Verification |
|---|---|---|---|---|---|
| 7 | [Charged Bartnik Dipole Sandwich](fusions/07-charged-bartnik-dipole/) | Pillars #2 + #6 | Charged dipole sandwich extension preserving the dominant energy / Einstein–Maxwell constraint with explicit outer-minimizing calibration and sharp mass upper bound. | [10.5281/zenodo.24679332](https://doi.org/10.5281/zenodo.24679332) | `python3 -I -S fusions/07-charged-bartnik-dipole/verify_charged_bartnik.py` |
| 8 | [5D Myers–Perry Doubly-Spinning WCC](fusions/08-myers-perry-5d-wcc/) | Extends Pillar #4 to 5D | Sharp second-order Sorce–Wald comparison inequality for five-dimensional doubly-spinning Myers–Perry black holes, certified across exact rational parameter regions. | [10.5281/zenodo.24680592](https://doi.org/10.5281/zenodo.24680592) | `python3 -I -S fusions/08-myers-perry-5d-wcc/verify_wcc_higher.py` |
| 9 | [Rotating Kerr–de Sitter Dipole QNM](fusions/09-kerr-de-sitter-dipole-qnm/) | Pillars #1 + #5 | Certified $2^{-48}$ enclosures for the rotational frequency split ($[4194175, 4196481]/2^{48}$) and damping rates ($[8388543, 8389697]/2^{48}$) of the $m = \pm 1$ scalar dipole modes on a closed near-Nariai Kerr–de Sitter box. | [10.5281/zenodo.24680594](https://doi.org/10.5281/zenodo.24680594) | `python3 -I -S fusions/09-kerr-de-sitter-dipole-qnm/verify_kerr_ds.py` |
| 10 | [KNdS Unique $\beta = 1/2$ Dipole Crossing](fusions/10-knds-scc-dipole-crossing/) | Pillars #3 + #4 + #9 | Isolates a purely damped axisymmetric scalar dipole across a closed Kerr–Newman–de Sitter box, proves nonzero transmission to the right future Cauchy horizon, and proves a unique transverse crossing of $\beta_1 = s/\kappa_- = 1/2$ localized to $2^{-26}$ (`Challenge/Basic.lean`: Lean 4.33.1, `0 sorry · 0 native_decide`). | [10.5281/zenodo.24683510](https://doi.org/10.5281/zenodo.24683510) | `python3 -I -S fusions/10-knds-scc-dipole-crossing/verify_knds_scc.py` |
| 11 | [5D Charged Bartnik Dipole–Quadrupole Sandwich](fusions/11-5d-charged-bartnik/) | Extends Fusion #7 to 5D ($S^3$) | Exact 5D charged quasi-spherical upper mass bound $m^* = 1 + q - a^2 - (1-q)b^2/[4(2-q)] - 3(1-q)c^2/(11-3q)$, exact dipole–quadrupole sandwich width, dipole resolvent amplification $2/(2-q)$, explicit analytic hypotheses `(U1)/(U2)/(L1)` with unconditional McCormick–Miao lower floor (`Challenge/Basic.lean`: Lean 4.33.1, `0 sorry · 0 native_decide`). | [10.5281/zenodo.24692907](https://doi.org/10.5281/zenodo.24692907) | `python3 -I -S fusions/11-5d-charged-bartnik/verify_5d_charged_bartnik.py` |
| 12 | [Higher-Dimensional Multi-Horizon Charged Penrose](fusions/12-nd-charged-penrose/) | Extends Pillar #2 to $n \ge 3$ | Exact sharp multi-horizon constant $b_{N,n} = (2s-1)/s^2$ ($s = N^{1/(n-1)}$), $n$-independent conformal ODE $\psi'' = -k\psi^{-3}$, exact saturation gap $(s-1)(1-h^2)$, strict monotonicity in $N$ and $n$, and exact rational $N=2$ counterexample witnesses in 4D, 5D ($m=17503/15200$, margin $37/3800$), and 6D ($m=8371/7600$, margin $27/7600$) (`Challenge/Basic.lean`: Lean 4.33.1, 13 theorems, `0 sorry · 0 native_decide`). | [10.5281/zenodo.24693536](https://doi.org/10.5281/zenodo.24693536) | `python3 -I -S fusions/12-nd-charged-penrose/verify_nd_charged_penrose.py` |
| 13 | [Purely Damped Spin-$s$ Modes of RNdS ($\ell=2$ Hierarchy)](fusions/13-rnds-spin-hierarchy/) | Extends Pillar #3 to coupled $\Phi_\pm$ | Exact $2^{-120}$ interval isolation of neutral scalar and Kodama–Ishibashi gravito-electromagnetic ($\Phi_+, \Phi_-$) $\ell=2$ purely damped modes with nonzero Cauchy-horizon transmission $\mathcal{J}$ and strict hierarchy $1/2 < \beta_S < \beta_{\Phi_+} < \beta_{\Phi_-}$ ($\beta_{\Phi_+} - \beta_S \ge 0.470483 > 2/5$, `Challenge/Basic.lean`: Lean 4.33.1, 11 theorems, `0 sorry · 0 native_decide`). | [10.5281/zenodo.24694512](https://doi.org/10.5281/zenodo.24694512) | `python3 -I -S fusions/13-rnds-spin-hierarchy/verify_gr12_spin_qnm.py` |
| 14 | [Coupled Spin-Weight QNMs on Rotating KdS](fusions/14-kds-spin-hierarchy/) | Extends Fusion #9 to $s \in \{0, \pm 1, \pm 2\}$ | Coupled inner-angular/outer-radial Rouché isolation of 16 modes ($\ell \le 2$, $m = \pm 1$) on slow-rotation near-Nariai KdS boxes (`--alt` verified), uniform Zeeman split $[4194047, 4196609]/2^{48}$, strict real-frequency hierarchy $\operatorname{Re}\omega(\ell=1) < \operatorname{Re}\omega(\ell=2, |s|=2) < \operatorname{Re}\omega(\ell=2, s \in \{0,\pm 1\})$, Suzuki–Takasugi–Umetsu Eq. (3.1) sign erratum fix, and 20 Lean 4.33.1 theorems (`0 sorry · 0 native_decide`). | [10.5281/zenodo.24695236](https://doi.org/10.5281/zenodo.24695236) | `python3 -I -S fusions/14-kds-spin-hierarchy/verify_gr14_kds_spin.py` |
| 15 | [RNdS Coupled $\Phi_\pm$ Purely Damped QNMs & SCC](fusions/15-rnds-electromagnetic-gravitational-scc/) | Extends Pillar #3 & Fusion #13 to $\ell \in \{2,3,4\}$ across 3 slices | Exact $2^{-120}$ Frobenius/Taylor-chart isolation of 36 transmitted purely damped modes ($\{S, \Phi_+, \Phi_-\} \times \{\ell=2,3,4\text{ fundamental}; \ell=2\text{ window}\}$) on three near-extremal RNdS slices ($r_- \in \{3/4, 13/16, 57/64\}$, `--alt` verified, 26/26 `--mutate` rejected), strict fundamental hierarchy $\beta_S < \beta_{\Phi_+} < \beta_{\Phi_-}$, explicit Slice B $\beta = 1/2$ window ($\beta_S(\ell=2) < 1/2 < \beta_{\Phi_+}(\ell=2)$), $\ell=2$ overtone inversion, charge monotonicity, $10^{-5}$ de Sitter ladder, and 11 Lean 4.33.1 theorems (`0 sorry · 0 native_decide`). | Pending | `python3 -I -S fusions/15-rnds-electromagnetic-gravitational-scc/verify_gr15_rnds_phi.py` |

---

## How the Pillars Interlock

Three shared analytical and computational engines connect the six core theorems and drive the nine fusions:

1. **Dyadic-Interval & Bernstein Spectral Enclosures (Pillars #1, #3, #5 $\to$ Fusions #9, #10).**
   Separated black-hole perturbation equations reduce to rational recurrence relations, Wronskian/Neumann-tail contractions, and polynomial positivity inequalities on closed parameter boxes. Combining Sturm–Liouville / Rayleigh–Ritz comparison (Pillar #1) with near-Nariai Pöschl–Teller perturbation theory (Pillar #5) yields certified rotational splitting in Kerr–de Sitter (Fusion #9). Combining that angular-radial enclosure with the RNdS Neumann-tail contraction (Pillar #3) and Kerr–Newman subextremal geometry (Pillar #4) isolates the transmitted $\beta_1 = 1/2$ Strong Cosmic Censorship crossing in Kerr–Newman–de Sitter (Fusion #10).

2. **Horizon-Barrier & Second-Order Variational Comparison (Pillar #4 $\to$ Fusions #8, #10).**
   In the Sorce–Wald framework, subextremal stability against overcharging and overspinning reduces to exact positivity of the second-order canonical energy comparison form along first-order optimal perturbations. Factoring the horizon polynomial in dimensionless area-ratio coordinates yields closed-form sharp constants for 4D Kerr–Newman (Pillar #4) and generalizes directly to the two-spin horizon geometry of 5D Myers–Perry black holes (Fusion #8).

3. **Quasi-Spherical Calibrations & Multi-Horizon Constraint Geometry (Pillars #2, #6 $\to$ Fusions #7, #11, #12).**
   Exact algebraic slacks on quasi-spherical foliations with outer-minimizing calibrations produce explicit Bartnik mass upper bounds beating Miao's spherical collar by $R b^2 / 18$ (Pillar #6). Coupling the dipole sandwich ansatz with the Einstein–Maxwell horizon charge barriers of the charged Penrose inequality (Pillar #2) yields the 4D charged Bartnik dipole sandwich (Fusion #7), and lifting the charged quasi-spherical operator to $S^3$ leaves in five spacetime dimensions yields the exact dipole–quadrupole sandwich and $2/(2-q)$ amplification factor (Fusion #11). Lifting the multi-horizon H\"older charge ceiling and $n$-independent Brill–Lindquist conformal ODE to arbitrary spatial dimension $n \ge 3$ yields the exact sharp constant $b_{N,n} = (2s-1)/s^2$ ($s = N^{1/(n-1)}$) and exact rational $N=2$ counterexample witnesses in 5D and 6D (Fusion #12).

---

## Repository Layout

```text
einstein-gr-pillars/
├── README.md
├── verify_all.sh
├── pillars/
│   ├── 01-kerr-spin2-bstar/
│   ├── 02-penrose-charged-multi-horizon/
│   ├── 03-scc-rnds-qnm/
│   ├── 04-wcc-sorce-wald-kerr-newman/
│   ├── 05-nohair-sds-quadrupole-qnm/
│   └── 06-bartnik-dipole-mass/
└── fusions/
    ├── 07-charged-bartnik-dipole/
    ├── 08-myers-perry-5d-wcc/
    ├── 09-kerr-de-sitter-dipole-qnm/
    ├── 10-knds-scc-dipole-crossing/
    ├── 11-5d-charged-bartnik/
    ├── 12-nd-charged-penrose/
    ├── 13-rnds-spin-hierarchy/
    ├── 14-kds-spin-hierarchy/
    └── 15-rnds-electromagnetic-gravitational-scc/
```

Each subdirectory is self-contained and includes its LaTeX source (`paper.tex` or `main.tex`), compiled PDF, verification script(s), SHA-256 manifest (`VERIFY.md` or `AUDIT_BUNDLE.md`), and any accompanying Lean 4 modules.

---

## Quick Facts & Verification

| Field | Value |
|---|---|
| **MSC2020** | `83C57` (Black holes), `83C75` (Space-time singularities, cosmic censorship), `83C05` (Einstein's equations), `34L15` (Eigenvalue estimation), `68V20` (Formalization of mathematics) |
| **Scope of Collection** | 15 Zenodo-archived manuscripts (6 core pillars + 9 cross-theorem fusions): Kerr spin-2 Teukolsky–Starobinsky infimum ($150.5725059 < b_* < 150.5725061$), multi-horizon charged Penrose inequality ($b_{N,n} = (2s-1)/s^2$, $n \ge 3$), Sorce–Wald WCC (4D Kerr–Newman & 5D Myers–Perry), Bartnik quasi-local mass sandwiches (4D & 5D), and dyadic-interval QNM enclosures for SdS, RNdS, KdS, and KNdS Strong Cosmic Censorship |
| **Scope Boundaries** | Per-mode QNM enclosures certify isolated modes on explicit closed parameter boxes (global spectral gap remains open where noted); Bartnik upper bounds state explicit analytic hypotheses `(U1)/(U2)/(L1)`; Lean 4 Kerr module parameterizes 4 textbook Sturm–Liouville interface hypotheses in `AngularSpectrum` |
| **Formal & Exact Verification** | 11 pure-stdlib `python3 -I -S` verifiers, 4 exact SymPy/NumPy verifiers (`python3 -B`), and 8 Lean 4.33.1 formalizations (`0 sorry`, `0 native_decide`, standard axioms `{propext, Classical.choice, Quot.sound}`) |
| **One-Command Check** | `bash verify_all.sh` |

---

## For Mathematicians & Referees — Independent Validation

Independent verification, physical/analytic hypothesis audits, and counterexample reports are welcomed.

- **Report issues or counterexamples:** Open a [GitHub Issue](https://github.com/BeaconLight-Research/general-relativity-black-hole-theorems/issues) or email **Drew Garman** at `dru@drewgarman.dev`.
- **2027 Lean 4 Preprints Hub:** [BeaconLight-Research/beaconlight-lean4-preprints-2027](https://github.com/BeaconLight-Research/beaconlight-lean4-preprints-2027)
- **Sibling Mathematical Repositories:**
  - [idirectships/solved-conjectures](https://github.com/idirectships/solved-conjectures) — Archival monorepo across 51 open-problem bundles
  - [BeaconLight-Research/alan-lew-conjecture-1-5](https://github.com/BeaconLight-Research/alan-lew-conjecture-1-5) — Alan Lew's Conjecture 1.5 (Lean 4.33.1 + 12 exact certificates)
  - [BeaconLight-Research/erdos-170-19-610-certified-proofs](https://github.com/BeaconLight-Research/erdos-170-19-610-certified-proofs) — Open Erdős problems (`#128`, `#170`, `#19`, `#610`)
  - [BeaconLight-Research/quantum-mub10-ame84-and-borsuk4](https://github.com/BeaconLight-Research/quantum-mub10-ame84-and-borsuk4) — Discrete geometry (Borsuk $d=4,5,6$), quantum information (`AME(8,4)`, $\mathbb{C}^{10}$ MUBs), and $\mathrm{CAT}(0)$ tensor rank
  - [BeaconLight-Research/spectral-graph-and-simplicial-theorems](https://github.com/BeaconLight-Research/spectral-graph-and-simplicial-theorems) — Spectral graph, simplicial, and Steklov theorems
