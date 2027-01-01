# gt-standalone

A standalone extraction of the claimed isomorphism

```
Gal(Q̄/Q) ≅ GT̂
```

(the absolute Galois group of the rationals and the profinite Grothendieck–Teichmüller group) from [constantterm/gln](https://github.com/constantterm/gln), commit `9924a353b78b2920c20fdf585ae0e302d6206451`.

**The proof is not mine.** It belongs to the upstream author. My part is extracting it and running checks. I am not a researcher in this field.

**Status:** machine-checked, but **not reviewed by a specialist**. This README and the statement check were AI-assisted (see [Credits](#credits)).

**Scope:** This extracts main, main', and iso. It does not extract the derivation of upstream's IharaIsomorphism, and it does not establish equivalence with upstream's challenge statement.

- By standalone we don't mean to imply it is small, minimal or easy to read but rather "closed under its own dependencies".


## What is claimed

This repository contains `PadicSections.GrothendieckTeichmullerTheory.iso`, `main` and `main'`.

**Relation to upstream's own statement.** Upstream's `Challenge.lean` states this as `IharaIsomorphism` (part of `section_conjecture_theorem`), using different definitions. Upstream derives `IharaIsomorphism` from `main` (see [`IharaIsomorphism.lean`](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/AnabelianGeometry/TeichmullerForms/Ihara/IharaIsomorphism.lean) and [`Action.lean`](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/AnabelianGeometry/TeichmullerForms/Ihara/Action.lean)). That derivation is **not included or checked here**, it depends on a much larger part of upstream, and it does not show that the two statements are equivalent. `iso` itself is not named in upstream's `Challenge.lean`.

Let F̂₂ be the free profinite group on x, y. A *GT pair* is (m, f), with m in Ẑ and f in the closure of the commutator subgroup of F̂₂, such that, writing λ = 2m+1 and z = (xy)⁻¹:

```
f(x,y) f(y,x) = 1
f(z,x) zᵐ f(y,z) yᵐ f(x,y) xᵐ = 1
f(x12, x23·x24) f(x13·x23, x34) = f(x23, x34) f(x12·x13, x24·x34) f(x12, x23) (in B̂₄)
x ↦ x^λ, y ↦ f⁻¹ y^λ f is bijective on F̂₂
```

The theorem says that for every embedding Q̄ → ℂ, a suitable "marking" of the geometric fundamental group of P¹ minus {0, 1, ∞} exists, and that for every such marking there is a continuous bijection σ ↦ (m, f) from Gal(Q̄/Q) onto the GT pairs such that:

- the action of σ, by conjugation by a lift, is the one given by (m, f);
- composition in Gal(Q̄/Q) matches composition of these actions;
- σ(ζ) = ζ^λ on roots of unity (the cyclotomic character).

## Where to read the statement

In `AnabelianGeometry/GrothendieckTeichmuller/ProfiniteGroups/ProfiniteCompletion/`:

- `Defs.lean` (imports only Mathlib): the GT pairs, the action, the marking
- `Statement.lean` (imports only `Defs`): `Iso`

At the repository root (standalone challenge files, pure `Mathlib` only):

- `ChallengeDefs.lean` (118 lines): verbatim copy of `Defs.lean`
- `Challenge.lean` (16 lines): verbatim `def Iso` from `Statement.lean`, plus `theorem main : Main := sorry` and `theorem iso : Iso := sorry`

**If you know this area, checking these files is the most useful thing you can do.** Please open an issue if anything is wrong or weaker than it should be.

## Checks run (31 December 2026)

All checks below ran from [`gt-challenge.ipynb`](gt-challenge.ipynb) on a free Kaggle CPU session (4 cores, 31 GiB RAM, no accelerator), against commit `0ccf080`. The Lean sources are unchanged since.

| Check | Result |
| --- | --- |
| `lake build CheckGT ChallengeDefs Challenge` (Lean 4.34.1) | Built (9,691 jobs); `Challenge.lean` has the 2 expected `sorry` warnings (`main`, `iso`) |
| `#print axioms` for `main`, `main'`, `iso` | Only `propext`, `Classical.choice`, `Quot.sound` |
| `pp.all` diff of `Main` and `Iso`, `CheckGT` vs `Challenge` | Identical |
| Word search of the proof files and `CheckGT.lean` for `sorry`, `axiom`, `native_decide` and similar | No matches |
| Upstream comparison | 764 `.lean` files and `LICENSE` byte-for-byte identical |
| `leanchecker` (Lean's own kernel, trusts imported Mathlib), `LEAN_NUM_THREADS=2` | Exit code `0`; 762 proof files and `CheckGT` replayed |
| `nanoda` (independent kernel) on the export of `main`, `main'`, `iso` | Exit code `0`; 99,976 declarations, no errors |
| `con-leche --compare Challenge CheckGT` (verified external checker) | Exit code `0`: 775,673 solution decls accepted, 762,108 challenge decls accepted, 2 axioms (`main`, `iso`) justified by `CheckGT`, peak RSS 5.45 GiB |
| comparator.json | Unverified. Kaggle container lacks landrun sandboxing | 

SHA-256 of the file nanoda checked: `c3ddfb0f3c656ab76b9ff8761347802440cb16af7c1fc913e2ccefe95cff3760`. Logs are in `logs/`.

### Notes on the standalone challenge

- `ChallengeDefs.lean` and `Challenge.lean` are kept as **two separate files** (mirroring upstream `Defs.lean` and `Statement.lean`) so Lean generates the exact same file-local `_proof_n` names (`Iso._proof_1/2/3`) as `CheckGT`. A `pp.all` diff of `Main` and of `Iso` between `CheckGT` and `Challenge` is empty.
- Merging both into one file caused Lean to deduplicate those auxiliary proof terms against earlier ones in `Gen`/`Ind`, which `con-leche --compare` rejected as differently named declarations even though the types were identical.
- `comparator.json` matches upstream's schema for `main` and `iso`. `leanprover/comparator` itself was not run on Kaggle because the container lacks `landrun` sandboxing.
- `main'` lives in `FundamentalGroups/Marking/Statement.lean`, and upstream's `IharaIsomorphism` is stated in `constantterm/gln`'s `Challenge.lean`; neither is included in the 16-line `Challenge.lean`. So `con-leche --compare` covered `main` and `iso`, not `main'`.

## What has not been established

- That the Lean statements faithfully express the classical conjecture. AI models read `Main` and `Iso` and found that they matched; that is a first pass, not an expert audit. See [`review/`](review/).
- `Main'` has not been reviewed, and the upstream challenge's definitions have not been compared in detail with these.
- That the argument is understood mathematically. It is spread over hundreds of files, and I have not read or understood it.

## Reproduce

Requires [elan](https://github.com/leanprover/elan).

```sh
lake exe cache get
lake build CheckGT
LEAN_NUM_THREADS=2 lake env leanchecker CheckGT AnabelianGeometry ForMathlib
```

`LEAN_NUM_THREADS=2` limits memory use; without it, the process was killed on a 31 GiB machine. Keep all three names in the last command: they are module prefixes, and `CheckGT` alone would replay only that file.

For nanoda, using [lean4export](https://github.com/leanprover/lean4export) at tag `v4.34.0` (built with Lean 4.34.1) and [nanoda_lib](https://github.com/ammkrn/nanoda_lib) at commit `7aa17cf6d5aca6a298db935f5a317076db2d1e25`:

```sh
P=PadicSections.GrothendieckTeichmullerTheory
lake env /path/to/lean4export CheckGT -- $P.main "$P.main'" $P.iso > /tmp/gt.ndjson
/path/to/nanoda_bin logs/nanoda.json
```

For `con-leche --compare`, using [leanprover/con-leche](https://github.com/leanprover/con-leche):

```sh
lake build ChallengeDefs Challenge CheckGT
/path/to/con-leche --progress=10% --olean --search-path="$(lake env printenv LEAN_PATH)" --compare Challenge CheckGT
```

## Contents

| Path | Origin |
| --- | --- |
| `AnabelianGeometry/GrothendieckTeichmuller/` (669 files) | upstream, unmodified |
| `AnabelianGeometry/RiemannExistence/` (88 files) | upstream, unmodified |
| `ForMathlib/Compatibility*` (7 files) | upstream, unmodified |
| `LICENSE` | upstream, unmodified |
| `lakefile.toml`, `CheckGT.lean`, `ChallengeDefs.lean`, `Challenge.lean`, `comparator.json`, `NOTICE`, `README.md`, `RESEARCH_LOG.md`, `lake-manifest.json`, `logs/`, `gt-challenge.ipynb` | added here |

Two of the upstream files, `ForMathlib/Compatibility/Basic.lean` and `ReindexedBasis.lean`, are not imported, so they are neither built nor checked.

## License

Apache License 2.0, as upstream. See `LICENSE` and `NOTICE`.

## Credits

- **Upstream proof:** the author of [constantterm/gln](https://github.com/constantterm/gln).
- **DeepSeek Flash 1214:** manual work at the start of the investigation.
- **Gemini Helium:** the first half of the investigation, the standalone `ChallengeDefs.lean`/`Challenge.lean` split (fixing the file-local `_proof_n` mismatch), the `con-leche --compare` verification workflow, and the updated README draft.
- **Claude Sonnet 5.6:** the later verification steps, the statement check, the upstream comparison, the combined notebook and drafts of this README.
