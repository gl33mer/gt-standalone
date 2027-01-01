# Statement review: do the Lean definitions state the classical conjecture?

**This is an AI review (Claude), not expert review.** A Claude model also did the earlier statement check and drafted the README, so it is not independent of those.

Reviewed: `ChallengeDefs.lean` and `Challenge.lean` on `main` at `4f4e9c6`, 1 January 2027. Method: reading the Lean against published definitions. Nothing new was compiled or computed. The marking argument and blind-pass results were added afterwards.

## Verdict

No discrepancy found between `Iso` and the classical statement "Ihara's map Gal(Q̄/Q) → GT̂ is an isomorphism". This relies on the literature results listed under "Relied on, not checked".

## Sources

- [S] L. Schneps, [The Grothendieck–Teichmüller group GT̂: a survey](https://webusers.imj-prg.fr/~leila.schneps/SchnepsGT.pdf), §1.1 and §3.1 (pp. 185–186, 198–199).
- [W] T. Willwacher, [The Grothendieck–Teichmüller group](https://people.math.ethz.ch/~wilthoma/docs/grt.pdf) (lecture notes, in progress), Definition 1.2, Theorem 1.2, Conjecture 1.1 (pp. 7–8).

## Clause by clause

| Lean | Classical object | Source | Result |
| --- | --- | --- | --- |
| `Hat G` | profinite completion (Mathlib's) | [W] Ex. 1.3 | Match |
| `ProfiniteInt₃`, `zp g m` | Ẑ and g^m | [W] p. 7 | Match |
| `F2`, `fx`, `fy` | F̂₂ on x, y | [S] §1.1 | Match |
| `lp g m` = g^m g^m g | g^λ with λ = 2m+1 | [S], [W] | Match |
| `ev a b f` | f(a, b) | [S] p. 185 | Match |
| `der` | f in the derived group of F̂₂ (closure) | [S] p. 185, [W] Def. 1.2 | Match |
| `two` | f(x,y) f(y,x) = 1 | [S] (I), [W] (1.2) | Match |
| `three` | f(z,x) z^m f(y,z) y^m f(x,y) x^m = 1, xyz = 1 | [W] (1.3), [S] (II) | Match; see sign note |
| `artinBraidRelations`, `Br 3` | braid group B₄ (`n` counts generators) | [S] §1.1 | Match |
| `x12` … `x24` | x_ij = σ_{j−1}⋯σ_i²⋯σ_{j−1}⁻¹ | [S] p. 185 | Match |
| `five` | f(x12, x23x24) f(x13x23, x34) = f(x23, x34) f(x12x13, x24x34) f(x12, x23) | [W] (1.4) | Match |
| `act m f` | x ↦ x^λ, y ↦ f⁻¹ y^λ f | [S] p. 186, [W] Def. 1.2 | Match |
| `bij` | the endomorphism is invertible | [S] p. 186 | Match, via a lemma (below) |
| composition clause in `Iso` | (λ,f)(μ,g) = (λμ, f·F(g)) | [S] p. 186 | Match: it is composition F∘G |
| `Qb` | an algebraic closure of Q | | Match |
| cyclotomic clause | σ(ζ) = ζ^λ | [S] p. 199 | Match |

**Sign note.** [W] Definition 1.2 prints m = (1−λ)/2, while [W] §1.2 and [S] use m = (λ−1)/2. Complex conjugation (λ = −1, f = 1) shows which is right. With m = −1 relation (II) reads z⁻¹y⁻¹x⁻¹ = 1, which holds. With m = +1 it reads zyx = 1, which fails in the free group. The Lean uses (λ−1)/2.

**Braid convention.** [W] writes x13 as σ1⁻¹σ2²σ1 and the Lean as σ2σ1²σ2⁻¹. The braid relation makes these equal.

## What the isomorphism needs

From `Iso`, one marking π already gives a bijection from Gal(Q̄/Q) onto the GT pairs that respects composition. Composition of `act` determines the pair product, so this is a group isomorphism, provided `act` is injective on GT pairs. That part depends only on `Hat`, the pair conditions, `act` and `Qb`.

`Mark`, `Gen`, `Ine`, `Ind` and the complex-conjugation condition matter for the stronger claim that the map is **Ihara's** map. Read against [S] §3.1:

- `InertiaOutsideCusps` gives the kernel of π onto the fundamental group of P¹ minus {0, 1, ∞}. Match.
- `Gen` takes x, y as counterclockwise inertia generators at 0 and 1. Match.
- `cj` requires complex conjugation to invert both x and y, as for the real base point 01. Match. This fixes the marking up to inner automorphisms (see below).

## All markings are equivalent

`Iso` holds for every π satisfying `Mark`, which could in principle be stronger than the classical statement about one marking. It is not, by this hand argument (not formalised).

Let π and π′ satisfy `Mark j`. Both are surjective with the same kernel, so π′ = α∘π for an automorphism α of F̂₂. Write ι for x ↦ x⁻¹, y ↦ y⁻¹.

1. The valuations over t = 0 are conjugate under the geometric group, so by `m0` α sends x to a conjugate of a power of x. The action on roots of t forces the power to be 1. Likewise for y at t = 1.
2. So β = Ad(c)∘α, for some c, has β(x) = x and β(y) = f⁻¹yf.
3. `cj` for π and π′ gives ι∘β = β∘ι∘Ad(u) = Ad(h)∘β∘ι with h = β(ι(u)). Applied to x, h centralises x, so h = x^k.
4. Applied to y, this gives ι(f) = y⁻ⁿ f x⁻ᵏ for some n. Abelianising f ≡ x^p y^q gives k = 2p and n = 2q.
5. Then f′ = y^(−q) f x^(−p) is fixed by ι, so f′ = 1. Hence β = Ad(x^(−p)), and α is inner.

For π′ = Ad(w)∘π the same map s works, after changing each lift by an element of the geometric group. No condition at ∞ is needed: it follows.

This uses two facts about F̂₂: the centraliser of x is the closure of ⟨x⟩ (likewise y), and only the identity is fixed by ι ([S] §1.4).

## Non-vacuity

- (m, f) = (0, 1) and (−1, 1) satisfy all five pair conditions (hand check, not yet in Lean).
- `Iso` asserts that a marking exists for every embedding j. An embedding Q̄ → ℂ exists.

## Relied on, not checked

1. Drinfeld's pentagon in B̂₄ (used here) is equivalent to Ihara's five-term relation in K̂(0,5) ([S] (III)).
2. An invertible endomorphism of this form has an inverse of the same form ([S] p. 186).
3. `act` is injective on GT pairs.
4. Mathlib's `ProfiniteCompletion`, `ValuationSubring` and `AlgebraicClosure` mean what their names say.

## Blind pass (1 January 2027)

Method and prompts: `BLIND_PASS.md`. `input_a` is the real file. `input_b` has one planted error: in the pentagon, `b5 * b6` (x24·x34) is replaced by `b2 * b6` (x23·x34). Replies are in `blind-*.md`.

| Reader | Recognised the conjecture (A) | GT relations on A | Planted error in B |
| --- | --- | --- | --- |
| Gemini Helium (High) | Yes | Match | **Caught** at Prompt 1 |
| ChatGPT (Think, free tier) | Yes | Match | **Missed**: called it the standard pentagon, at both prompts |

By the rule fixed beforehand, ChatGPT's "no mismatch" on the real file carries little weight. Gemini's carries more.

Points raised on the real file:

- **Universal quantification over π** (both readers): answered by the argument above.
- **Invertibility as bijectivity on F̂₂** (both): relies on item 2 above.
- **Inertia, normality of the kernel, group law via `act`** (ChatGPT): proof obligations or items 2–3 above, not mismatches.

Limits: two readers, one run each, one planted error. The definitions are recognisable despite the renaming. Gemini had worked on this project in earlier sessions, though these chats were temporary.

## Suggested Lean tests (not done)

1. The two pairs above satisfy `IsGrothendieckTeichmullerPair`.
2. `act` is injective on GT pairs.
3. From `iso`, derive a topological group isomorphism between Gal of Mathlib's `AlgebraicClosure ℚ` and GT̂ defined as a group of automorphisms. This would remove `Mark`, `Gen` and `Ind` from what a reader must trust.
