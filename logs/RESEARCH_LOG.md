# Research log: standalone extraction of the Gal(Q̄/Q) ≅ GT̂ claim

Last updated: 30 December 2026. AI-assisted.

- Upstream: https://github.com/constantterm/gln
- Upstream commit: `9924a353b78b2920c20fdf585ae0e302d6206451`
- Toolchain: `leanprover/lean4:v4.34.1`
- Mathlib pin: `d13f23b723b8a846827a245b89c10fc7d3f11612`
- Upstream license: Apache-2.0

## Extracted files

| Directory | Files | Lines |
|---|---|---|
| `AnabelianGeometry/GrothendieckTeichmuller/` | 669 | 66,413 |
| `AnabelianGeometry/RiemannExistence/` | 88 | 14,902 |
| `ForMathlib/` | 7 | 5,014 |
| Total | 764 | 86,329 |

Imports are only from `Mathlib`, `AnabelianGeometry` and `ForMathlib`.

A word search of these files for `sorry`, `admit`, `axiom`, `sorryAx`, `native_decide`, `ofReduceBool`, `ofReduceNat`, `implemented_by`, `extern`, `unsafe`, `partial`, `skipKernelTC` and `trustCompiler` found nothing.

## Checks

- [x] `lake build CheckGT`
- [x] `#print axioms` for `main`, `main'`, `iso`: only `propext`, `Classical.choice`, `Quot.sound`
- [x] `leanchecker`: passed (762 of 764 files; the other two are not imported)
- [x] `nanoda`: 99,976 declarations, no errors
- [x] All 764 `.lean` files and `LICENSE` identical to upstream
- [x] First-pass AI reading of the statement of `iso`
- [ ] Specialist review of `Defs.lean` and `Statement.lean`
- [ ] Review of `main` and `main'`
- [ ] Detailed comparison with the definitions in the upstream `Challenge.lean`

A passing kernel check shows the proof is accepted for the statement as written in Lean. It does not show that the statement expresses the classical conjecture.
