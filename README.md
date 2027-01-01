# gt-standalone

A standalone extraction of the claimed isomorphism Gal(Q̄/Q) ≅ GT̂
    (the absolute Galois group of the rationals and the profinite Grothendieck–Teichmüller group)

from [constantterm/gln](https://github.com/constantterm/gln), commit `9924a353b78b2920c20fdf585ae0e302d6206451`.

**Scope:** This extracts main, main', and iso. It does not extract the derivation of upstream's IharaIsomorphism, and it does not establish equivalence with upstream's challenge statement.

By 'standalone' we do not mean small, minimal, or easy to read, but 'closed under its own dependencies'.

**Relation to upstream's own statement:** The upstream repository states this in its `Challenge.lean` via the `IharaIsomorphism` clause. The `iso` theorem proven here is **not** named in upstream's `Challenge.lean`. Upstream also defines `IharaIsomorphism.lean` and `Action.lean` which contain the full Grothendieck–Teichmüller group formulation.

**The proof is not mine.** It belongs to the upstream author. My part is extracting it and running checks. I am not a researcher in this field.

**Status:** machine-checked, but **not reviewed by a specialist**. This README and the statement check were AI-assisted (see [Credits](#credits)).

## What is claimed

Upstream states this in its public `Challenge.lean` (the `IharaIsomorphism` clause, part of `section_conjecture_theorem`). This repository contains a smaller, independently buildable version, `PadicSections.GrothendieckTeichmullerTheory.iso`.

Let F̂₂ be the free profinite group on x, y. A *GT pair* is (m, f), with m in Ẑ and f in the closure of the commutator subgroup of F̂₂, such that, writing λ = 2m+1 and z = (xy)⁻¹:

1. `f(x,y) f(y,x) = 1` — from `Defs.lean` `two : f * ev fy fx f = 1`.
2. `f(z,x) zᵐ f(y,z) yᵐ f(x,y) xᵐ = 1` with m — from `Defs.lean` `three : ... zp (fx * fy)⁻¹ m * ...`. *Lean uses m directly in this relation; the cyclotomic character uses λ = 2m+1.*
3. `f(x12, x23·x24) f(x13·x23, x34) = f(x23, x34) f(x12·x13, x24·x34) f(x12, x23)    (in B̂₄)` — from `Defs.lean` `five`.
4. `x ↦ x^λ, y ↦ f⁻¹ y^λ f   is bijective on F̂₂` — from `Defs.lean` `act` definition and `bij` field; `lp g m = g^(2m+1)`.

The theorem says that for every embedding Q̄ → ℂ, a suitable "marking" of the geometric fundamental group of P¹ minus {0, 1, ∞} exists, and that for every such marking there is a continuous bijection σ ↦ (m, f) from Gal(Q̄/Q) onto the GT pairs such that:

- the action of σ, by conjugation by a lift, is the one given by (m, f);
- composition in Gal(Q̄/Q) matches composition of these actions;
- σ(ζ) = ζ^λ on roots of unity (the cyclotomic character) — from `Statement.lean` line 10, `σ z = z ^ (2 * k + 1)`. **Ihara; Schneps, "The Grothendieck–Teichmüller group: a survey"**. *As encoded in Defs.lean; if the two differ, Defs.lean is authoritative.*

## Where to read the statement

Root standalone files first: `ChallengeDefs.lean` and `Challenge.lean`. Then the upstream pair in `AnabelianGeometry/GrothendieckTeichmuller/ProfiniteGroups/ProfiniteCompletion/`:

- `Defs.lean` (imports only Mathlib): the GT pairs, the action, the marking
- `Statement.lean` (imports only `Defs`): `Iso`

The full path of `main'` is `AnabelianGeometry/GrothendieckTeichmuller/FundamentalGroups/Marking/Statement.lean`; it has no pure-Mathlib challenge file.


## Notes on the standalone challenge
This extracts `main`, `main'`, and `iso` from upstream's proof-n files (`proof_n` schema).
The `comparator.json` schema uses `landrun` sandboxing which is not available in the Kaggle container, so it remains unverified.
The `IharaIsomorphism` derivation in upstream depends on `main` and a much larger part of the proof; it is not included or checked here, and does not establish equivalence with upstream's challenge statement.
The `iso` theorem proven here is **not** named in upstream's `Challenge.lean`.

**If you know this area, checking these two files is the most useful thing you can do.**

**Reviewer checklist:**
- [ ] Read ChallengeDefs.lean and Challenge.lean; check the four GT relations
- [ ] Check marking and action
- [ ] Check `σ(ζ) = ζ^λ`
- [ ] Open an issue if anything is weaker than expected

Please open an issue if anything is wrong or weaker than it should be, or reply in the [Zulip thread](https://leanprover.zulipchat.com/#narrow/channel/113488-general/topic/Claimed.20.20GT.20proof.20-.20extraction.20from.20constantterm.2Fgln/with/657819206).

## Checks run (30 December 2026)

The following checks ran on Kaggle against this repository's extraction: `lake build CheckGT` (Lean 4.34.1, built), `#print axioms` for `main`, `main'`, `iso` (only `propext`, `Classical.choice`, `Quot.sound`), `leanchecker` (exit 0; 762 proof files and CheckGT replayed), `con-leche --compare` (exit 0: 775,673 solution decls accepted, 762,108 challenge decls accepted, 2 axioms (main, iso) justified by CheckGT, peak RSS 5.45 GiB), `comparator.json` (Unverified. Kaggle container lacks landrun sandboxing), word-search result, and build with 9,691 jobs; Challenge.lean has the 2 expected sorry warnings. The upstream comparison was done separately against [constantterm/gln@9924a35](https://github.com/constantterm/gln/tree/9924a35), file by file.

| Check | Result |
|---|---|
| `lake build CheckGT` (Lean 4.34.1) | Built |
| `#print axioms` for `main`, `main'`, `iso` | Only `propext`, `Classical.choice`, `Quot.sound` |
| `leanchecker` | exit 0; 762 proof files and CheckGT replayed |
| `con-leche --compare` | exit 0: 775,673 solution decls accepted, 762,108 challenge decls accepted, 2 axioms (main, iso) justified by CheckGT; `(main and iso; not main')` |
| `comparator.json` | Unverified. Kaggle container lacks landrun sandboxing |
| Word search of the proof files | found nothing |
| Build timeline | 9,691 jobs; Challenge.lean has the 2 expected sorry warnings |

(con-leche comparison covers `main` and `iso`; not `main'`)

SHA-256 of `/tmp/gt.ndjson`: `c3ddfb0f3c656ab76b9ff8761347802440cb16af7c1fc913e2ccefe95cff3760`. Logs are in `logs/`.

## What has not been established

- That the Lean statements faithfully express the classical conjecture. An AI model read `Iso` and found that it matched; that is a first pass, not an expert audit.
- `Main` and `Main'` have been machine-checked (Lean built and passed checks), but the statements have not been reviewed by a specialist. The upstream challenge's definitions have not been compared in detail with these.
- That the argument is understood mathematically. It is spread over hundreds of files, and I have not read or understood it.

## Reproduce

Requires [elan](https://github.com/leanprover/elan).

```bash
LEAN_NUM_THREADS=2 lake exe cache get
lake build CheckGT
LEAN_NUM_THREADS=2 lake env leanchecker CheckGT AnabelianGeometry ForMathlib
```

Keep all three names in the last command: they are module prefixes, and `CheckGT` alone would replay only that file.

<Memory note: the Kaggle container has limited RAM; if the Lean check OOMs, reduce `LEAN_NUM_THREADS` or use a persistent leaning cache.>

For nanoda, using [lean4export](https://github.com/leanprover/lean4export) at tag `v4.34.0` (built with Lean 4.34.1) and [nanoda_lib](https://github.com/ammkrn/nanoda_lib) at commit `7aa17cf6d5aca6a298db935f5a317076db2d1e25`:

```bash
P=PadicSections.GrothendieckTeichmullerTheory
lake env /path/to/lean4export CheckGT -- $P.main "$P.main'" $P.iso > /tmp/gt.ndjson
/con-leche --compare reproduce > /tmp/gt.con-leche.json
```

## Contents

| Path | Origin |
|---|---|
| `AnabelianGeometry/GrothendieckTeichmuller/` (669 files) | upstream, unmodified |
| `AnabelianGeometry/RiemannExistence/` (88 files) | upstream, unmodified |
| `ForMathlib/Compatibility*` (7 files) | upstream, unmodified |
| `ChallengeDefs.lean` | standalone |
| `Challenge.lean` | standalone |
| `comparator.json` | standalone |
| `gt-challenge.ipynb` | standalone |
| `review/` | standalone |
| `README_AUDIT.md` | standalone |
| `LICENSE` | upstream, unmodified |
| `lakefile.toml`, `CheckGT.lean`, `NOTICE`, `README.md`, `RESEARCH_LOG.md`, `lake-manifest.json`, `logs/` | added here |

Two of the upstream files, `ForMathlib/Compatibility/Basic.lean` and `ReindexedBasis.lean`, are not imported, so they are neither built nor checked.

## Word search of the proof files
A word search of the proof files for `sorry`, `admit`, `axiom`, `sorryAx`, `native_decide`, `ofReduceBool`, `ofReduceNat`, `implemented_by`, `extern`, `unsafe`, `partial`, `skipKernelTC` and `trustCompiler` found nothing.

## License

Apache License 2.0, as upstream. See `LICENSE` and `NOTICE`.

## Credits

- **Upstream proof:** the author of [constantterm/gln](https://github.com/constantterm/gln).
- **DeepSeek Flash 1214:** manual work at the start of the investigation.
- **Gemini Helium:** the first half of the investigation.
- **Claude Sonnet 5.6:** the later verification steps, the statement check, the upstream comparison and the draft of this README.
