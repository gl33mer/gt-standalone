# Research Log — Forensics of `constantterm/gln` (WIP)

Last updated: 2026-12-30 (UTC)
Upstream repo: https://github.com/constantterm/gln
Upstream commit: `9924a353b78b2920c20fdf585ae0e302d6206451`
Toolchain: `leanprover/lean4:v4.34.1`
Mathlib pin: `d13f23b723b8a846827a245b89c10fc7d3f11612`
Upstream license: Apache-2.0

## Status
- Extraction created locally at `/data/home/gt-standalone/` (DO NOT publish yet).
- **Still pending before any public release:**
  1. Full standalone `lake exe cache get && lake build CheckGT`.
  2. Confirm `#print axioms` output for `main`, `main'`, `iso` is strictly within `{propext, Classical.choice, Quot.sound}`.
  3. Run independent kernel checker (`lean4checker`, and optionally `nanoda`).
  4. Verify `ForMathlib/Compatibility` contents & note any Mathlib/Lean version nuances.
  5. Complete specialist-level semantic audit of every sub-definition in `Iso`, `Main`, `Main'`, `Mark`, `Gen`, `Ind`, `InertiaOutsideCusps`, `IsGrothendieckTeichmullerPair`, `ProfiniteInt₃`, `F2`, `act`, `lp`, `zp`.

## Verified Static Audit of `gt-standalone` (at commit `9924a353b...`)
- `AnabelianGeometry/GrothendieckTeichmuller/`: 669 files, 66,413 lines.
- `AnabelianGeometry/RiemannExistence/`: 88 files, 14,902 lines.
- `ForMathlib/Compatibility/`: 7 files, 5,014 lines.
- Total: 764 files, 86,329 lines (5,918,720 bytes raw tar — ~0.47% of `constantterm/gln`).
- Zero imports from `GaussianModel`, `ArtinConjecture`, `Functoriality`, `AutomorphicForms`, `AbcConjecture`, `ZilberPink`, `Motives`, `PCurvature`, `PadicHodgeTheory`, `Reciprocity`, `AbelianVarieties`, `AlgebraicGeometry`, or `Results`.
- Trust-boundary grep (`sorry`, `admit`, `axiom`, `sorryAx`, `native_decide`, `ofReduceBool`, `ofReduceNat`, `implemented_by`, `extern`, `unsafe`, `partial`, `skipKernelTC`, `trustCompiler`): **0 hits**.
- `set_option` scan: linter flags only, plus `maxHeartbeats 800000` (2), `synthInstance.maxSize 512` (1), `synthInstance.maxHeartbeats 200000` (1), `maxSynthPendingDepth 3` (1), `backward.isDefEq.respectTransparency false in` (5).

## Key Findings on the Broader `constantterm/gln` Repo
- MIT verification status (last seen Dec 29, 15:31 UTC): 5/8 passed (`challenge export`, `con-leche --compare`, `con-leche`, `nanoda`, `Lean paranoid`), 1 running (`comparator`), 2 no verdict (`con-ron`, 99.7 GB export too large), 0 rejected.
- Classical RH (`Main.riemann`): bare Mathlib `_root_.RiemannHypothesis`; 530 files, 0.0% overlap with `alpoge-dec14`. Spine: `Seed.claim` (planar-crossing diagonalization) -> separating price -> product formula -> non-degeneracy -> `ModelUltralimit` / `Flow` -> primes as periodic orbits -> Bezout + Castelnuovo + `h = 1/sqrt(X)` scale balance (`Integrals.lean:111-125`) -> Landau positivity (`Residues.nonneg`, `Hecke/Residues.lean:92-98`) -> functional equation.
- `ArtinAllFields.EF.heads`: 628,750 decls (`uses_seed 0`), via `SphereSpectrum` (309 files, mod-p Calegari–Geraghty patching), `GammaSpaces` (238 files, Segal Gamma-spaces), `TupleDescent` (`DescentTheorem₂`). `DedekindAll` resolves to Mathlib's `NumberField.dedekindZeta` + entire quotient on `1 < Re s` (global Dedekind conjecture via identity theorem).
- `IsLocalLanglandsData`: textbook Harris–Taylor/Henniart/Scholze characterization; non-vacuous via `LocalCorrespondence.LLC` proved in `Results.words` (`models.2.1`).
- `p_curvature_theorem`: calls `R.base.hasZeros (Join.weilBound ℚ).zeta` (`PCurvature/Hull/Unit/Main.lean:30`) — uses RH as an active geometric tool.
- Orphaned Shtuka island: `GaussianModel/AllRanks/ShtukaField/` (45 files, 0 `sorry`/`admit`/`axiom`), imported only by `Results/Clauses/Shtukas/OverIntegers.lean` (imported by `Results/Definitions.lean`, unused by headline theorems). Features two-legged embeddings `leg₁` (GL_n-invariant) / `leg₂` (twisted by `frob (log |det g|)`), `intField ≤ legField`, and `Frob_p(α, ξ) ≡ (α, ξ + log p) (mod 𝔭)` in `Cone/LucasCongruence.lean`.
- `AnabelianGeometry/TeichmullerForms/Ihara/IharaIsomorphism.lean`: connects `PadicSections.GrothendieckTeichmullerTheory.main` to `IsDrinfeldPair` (exact Drinfeld 1990 axioms: `commutator`, `twoCycle`, `hexagon`, `pentagon`, `apply_x`, `apply_y`) inside `Results.section_conjecture_theorem`.

## Claim Boundary (Strict)
Never conflate:
1. "Compiles cleanly in Lean's kernel using only the 3 standard axioms" (what `lake build` + `lean4checker` establishes).
2. "Faithfully encodes the classical mathematical conjecture with no subtle edge-case loopholes" (requires dedicated human specialist audit of every referenced definition).
