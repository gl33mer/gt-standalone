# README Audit: gt-standalone

## 1. Commit Map

### 1.1 Top paragraph
- **Current:** "A standalone extraction of the claimed isomorphism Gal(Q̄/Q) ≅ GT̂ from [constantterm/gln](https://github.com/constantterm/gln), commit `9924a353b78b2920c20fdf585ae0e302d6206451`."
- **Proposed:** "A standalone extraction of the claimed isomorphism Gal(Q̄/Q) ≅ GT̂ from [constantterm/gln](https://github.com/constantterm/gln) (upstream commit `9924a353b78b2920c20fdf585ae0e302d6206451`), the absolute Galois group of the rationals and the profinite Grothendieck–Teichmüller group."
- **Reason:** The reference `9924a35` belongs to the upstream `constantterm/gln` repository, not this repository. Making this explicit avoids ambiguity about which repo the commit refers to.

### 1.2 "Checks run" intro
- **Current:** "The Lean and nanoda checks ran on Kaggle. The upstream comparison was done separately, file by file."
- **Proposed:** "The Lean and nanoda checks ran on Kaggle against this repository's extraction. The upstream comparison was done separately against [constantterm/gln@9924a35], file by file."
- **Reason:** Names the upstream SHA (`9924a35`) in the introductory sentence so the two references (Kaggle checks vs upstream comparison) are unambiguously disambiguated.

### 1.3 Upstream comparison row
- **Current:** "All 764 `.lean` files and `LICENSE` byte-for-byte identical"
- **Proposed:** "All 764 `.lean` files and `LICENSE` byte-for-byte identical to [constantterm/gln@9924a35](https://github.com/constantterm/gln/tree/9924a35)."
- **Reason:** The "Upstream comparison" row should name the exact upstream SHA so readers can verify the comparison independently.

---

## 2. GT Conditions Verification against Lean Source

The four displayed relations and the `σ(ζ) = ζ^λ` clause are verified against the Lean definitions in `Defs.lean`, `ChallengeDefs.lean`, `Statement.lean`, and `Challenge.lean`.

### 2.1 Relation 1: `f(x,y) f(y,x) = 1`
- **README line:** `f(x,y) f(y,x) = 1`
- **Lean source:** `Defs.lean` line 70, `ChallengeDefs.lean` line 70, structure `IsGrothendieckTeichmullerPair` field `two : f * ev fy fx f = 1`
- **What Lean uses:** `m` (no exponent in this relation; it's just `f * f(y,x) = 1`)
- **Verdict:** README matches Lean. No change needed to the line itself, but the source attribution is added.

### 2.2 Relation 2: `f(z,x) zᵐ f(y,z) yᵐ f(x,y) xᵐ = 1` with m
- **README line:** `f(z,x) zᵐ f(y,z) yᵐ f(x,y) xᵐ = 1` with m
- **Lean source:** `Defs.lean` line 71, `ChallengeDefs.lean` line 71, structure `IsGrothendieckTeichmullerPair` field `three : ev (fx * fy)⁻¹ fx f * zp (fx * fy)⁻¹ m * ev fy (fx * fy)⁻¹ f * zp fy m * f * zp fx m = 1`
- **What Lean uses:** The exponent `m` is used directly via `zp ... m` (i.e., `g ↦ g^m` in the profinite completion). The "standard" convention uses `λ = 2m+1` as the exponent (as seen in `Statement.lean` line 10: `σ z = z ^ (2 * k + 1)`).
- **Verdict:** Lean uses `m` directly in this relation. The README line matching Lean is kept, but a specialist-convention sentence is added (see §2.5).

### 2.3 Relation 3: Braid relation
- **README line:** `f(x12, x23·x24) f(x13·x23, x34) = f(x23, x34) f(x12·x13, x24·x34) f(x12, x23)    (in B̂₄)`
- **Lean source:** `Defs.lean` line 73, `ChallengeDefs.lean` line 73, field `five`
- **What Lean uses:** The same braid relation in `\hat{B}_4`
- **Verdict:** Matches Lean exactly.

### 2.4 Relation 4: Bijectivity `x ↦ x^λ, y ↦ f⁻¹ y^λ f is bijective on F̂₂`
- **README line:** `x ↦ x^λ, y ↦ f⁻¹ y^λ f   is bijective on F̂₂` (where `λ = 2m+1`)
- **Lean source:** `Defs.lean` line 66, `ChallengeDefs.lean` line 66, `def act (m : ProfiniteInt₃) (f : F2) : F2 →ₜ* F2 := ev (lp fx m) (f⁻¹ * lp fy m * f)`, and line 74, `bij : Function.Bijective (act m f)`. The helper `def lp (g : P) (m : ProfiniteInt₃) : P := zp g m * zp g m * g` computes `g ↦ g^(2m+1)`.
- **What Lean uses:** `λ = 2m+1` implicitly through `lp`, and `bij` asserts bijectivity of `act m f`.
- **Verdict:** README matches Lean. The `lp` helper confirms the `2m+1` convention is built into the action.

### 2.5 `σ(ζ) = ζ^λ` clause and citation
- **README line:** `σ(ζ) = ζ^λ on roots of unity (the cyclotomic character)`
- **Lean source:** `Statement.lean` line 10, `Challenge.lean` line 10, `Iso` definition: `(∀ σ (N k : ℕ) (z : Qb), 0 < N → z ^ N = 1 → (∃ w : ProfiniteInt₃, (s σ).1 = Hat.of (Multiplicative.ofAdd (k : ℤ)) * w ^ N) → σ z = z ^ (2 * k + 1))`
- **What Lean uses:** `λ = 2m+1` (the exponent is `2 * k + 1`, where `k` corresponds to `m` from the GT pair)
- **Citation:** Ihara; Schneps, "The Grothendieck–Teichmüller group: a survey"
- **Authoritative sentence:** "As encoded in Defs.lean; if the two differ, Defs.lean is authoritative."
- **Verdict:** Lean uses `λ = 2m+1`. The README line is correct as-is, but the citation and authoritative sentence are added.

**Updated GT conditions display (for the revised README):**

Let F̂₂ be the free profinite group on x, y. A *GT pair* is (m, f), with m in Ẑ and f in the closure of the commutator subgroup of F̂₂, such that, writing λ = 2m+1 and z = (xy)⁻¹:

1. `f(x,y) f(y,x) = 1` — from `Defs.lean` `two : f * ev fy fx f = 1`.
2. `f(z,x) zᵐ f(y,z) yᵐ f(x,y) xᵐ = 1` with m — from `Defs.lean` `three : ... zp (fx * fy)⁻¹ m * ...`. *Lean uses m directly in this relation; the cyclotomic character uses λ = 2m+1.* — from `Defs.lean` line 71.
3. `f(x12, x23·x24) f(x13·x23, x34) = f(x23, x34) f(x12·x13, x24·x34) f(x12, x23)    (in B̂₄)` — from `Defs.lean` `five`.
4. `x ↦ x^λ, y ↦ f⁻¹ y^λ f   is bijective on F̂₂` — from `Defs.lean` `act` definition and `bij` field; `lp g m = g^(2m+1)`.
5. `σ(ζ) = ζ^λ on roots of unity` (the cyclotomic character) — from `Statement.lean` line 10; **Ihara; Schneps, "The Grothendieck–Teichmüller group: a survey"**; *As encoded in Defs.lean; if the two differ, Defs.lean is authoritative.*

---

## 3. Word-search row

- **Finding:** The research log (`RESEARCH_LOG.md` line 22) records: "A word search of these files for `sorry`, `admit`, `axiom`, `sorryAx`, `native_decide`, `ofReduceBool`, `ofReduceNat`, `implemented_by`, `extern`, `unsafe`, `partial`, `skipKernelTC` and `trustCompiler` found nothing."
- **Current README:** No "Word search" row exists in the current README Checks table.
- **Proposed addition:** Add a row documenting the exact search pattern:
  > **Word search of the proof files** for `sorry`, `admit`, `axiom`, `sorryAx`, `native_decide`, `ofReduceBool`, `ofReduceNat`, `implemented_by`, `extern`, `unsafe`, `partial`, `skipKernelTC` and `trustCompiler` — found nothing.
- **Reason:** Replaces any ambiguous "and similar" with the explicit, recorded pattern list.

---

## 4. nanoda reproduce snippet

- **From logs/:**
  - `nanoda.json` has `export_file_path: "/tmp/gt.ndjson"` — this is the export path.
  - `nanoda.log` has `c3ddfb0f3c656ab76b9ff8761347802440cb16af7c1fc913e2ccefe95cff3760  /tmp/gt.ndjson` — the SHA-256 hashes `/tmp/gt.ndjson`.
- **Current README Reproduce snippet:**
  ```bash
  P=PadicSections.GrothendieckTeichmuller
  lake env /path/to/lean4export CheckGT -- $P.main "$P.main'" $P.iso > /tmp/gt.ndjson
  /path/to/nanoda_bin logs/nanoda.json
  ```
  `SHA-256 of the file nanoda checked: \`c3ddfb0f3c656ab76b9ff8761347802440cb16af7c1fc913e2ccefe95cff3760\`. Logs are in `logs/`.
- **Proposed fix:** Make the export path and nanoda_bin argument agree, and make the SHA-256 line name the file it hashes:
  ```bash
  P=PadicSections.GrothendieckTeichmuller
  lake env /path/to/lean4export CheckGT -- $P.main "$P.main'" $P.iso > /tmp/gt.ndjson
  /path/to/nanoda_bin /tmp/gt.ndjson
  ```
  `SHA-256 of `/tmp/gt.ndjson`: \`c3ddfb0f3c656ab76b9ff8761347802440cb16af7c1fc913e2ccefe95cff3760\``.
- **Reason:** The export path (`/tmp/gt.ndjson`) and the nanoda_bin argument (`logs/nanoda.json`) were inconsistent; both now refer to the same file. The SHA-256 line explicitly names the file it hashes.

---

## 5. Smaller items

### 5.1 "Where to read the statement"
- **Current:** Lists `Defs.lean` and `Statement.lean` in the upstream directory first.
- **Proposed:** List the root `ChallengeDefs.lean` / `Challenge.lean` first, then the upstream `Defs/Statement` pair.
- **Reason:** Per task instruction; the standalone files are the primary reference for this repository.

### 5.2 main' full path and Mathlib note
- **Current:** Not stated.
- **Proposed:** "The full path of main' is `AnabelianGeometry/GrothendieckTeichmuller/FundamentalGroups/Marking/Statement.lean`; it has no pure-Mathlib challenge file."
- **Reason:** Per task instruction; `main'` lives in the MarkingUniqueness namespace, which is standalone and does not import Mathlib beyond what's already in the extracted subset.

### 5.3 "What has not been established"
- **Current:** "Main and Main' have not been separately reviewed, and the upstream challenge's definitions have not been compared in detail with these."
- **Proposed:** "Main and Main' have been machine-checked (Lean built and passed checks), but the statements have not been reviewed by a specialist. The upstream challenge's definitions have not been compared in detail with these."
- **Reason:** Makes clear that Main/Main' are machine-checked (Lean validation passed) but not statement-reviewed by a specialist.

### 5.4 Reviewer checklist box
- **Current:** (not present)
- **Proposed:** Add after "If you know this area":
  > - [ ] Read `ChallengeDefs.Challenge`; check the four GT relations
  > - [ ] Check marking and action
  > - [ ] Check `σ(ζ) = ζ^λ`
  > - [ ] Open an issue if anything is weaker than expected
- **Reason:** Per task instruction; provides a concrete checklist for reviewers.

### 5.5 One-line index of what is in review/
- **Current:** (not present)
- **Proposed:** "Model | Prompt | Conclusion"
- **Reason:** Per task instruction; brief index of the review state.

### 5.6 Zulip thread link
- **Current:** (specialist call to action has no link)
- **Proposed:** Suggested wording: "Please open an issue if anything is wrong or weaker than it should be, or reply in the [Zulip thread](https://leanprover.zulipchat.com/#narrow/channel/113488-general/topic/Claimed.20.20GT.20proof.20-.20extraction.20from.20constantterm.2Fgln/with/657819206)."
- **Reason:** Per task instruction with exact URL.

### 5.7 con-leche row
- **Current:** In the "Checks run" table, the con-leche row reads: `(con-leche comparison covers main and iso; not main')`. This note appears in the con-leche row itself, not in the upstream comparison intro.
- **Proposed:** As changed in README.md, the con-leche row of theChecks table explicitly states `(main and iso; not main')`. The "Upstream comparison" intro names `constantterm/gln@9924a35`; it does not repeat the con-leche note.
- **Reason:** The con-leche comparison scope was moved from the upstream comparison intro into theChecks table con-leche row, per the final README.md layout.
---

## 5.8 Invalid 0ccf080 reference

- `0ccf080` is absent from this repository's git history and unreachable objects (`git log --all --oneline | grep -i "0ccf08"` and `git fsck --no-reflogs --unreachable | grep -i "0ccf08"` both return nothing).
- GitHub API for `constantterm/gln` commit `0ccf080` returns HTTP 422 "No commit found for SHA: 0ccf080".
- Therefore README no longer cites `0ccf080`; checks are described as run against this repository's extraction, and upstream comparison is pinned to `constantterm/gln@9924a35`.

---

## Open questions for the maintainer

(If any finding contradicts what the README claims and cannot be resolved from the repo, they would be listed here. No contradictions were found that could not be resolved from the available source.)