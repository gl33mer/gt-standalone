# Blind pass

**Goal:** find out what a reader thinks the Lean says when it is not told what it is meant to say.

## Rules

- Use a model from a different family (not Claude). Two models are better.
- Fresh chat, with memory, web search and repository access off.
- Give it only one input file and prompt 1. No repo name, no mention of Galois, GT or this project.
- Decide pass or fail from the criteria below, fixed before running.
- Save each reply unedited as `review/blind-<model>-<A or B>.md`.

## Runs

The inputs are renamed copies of the Lean definitions; they have not been compiled. Run `input_a.lean` and `input_b.lean` in **separate** fresh chats. One of them is a control. Do not tell the model there is a control.

## Prompt 1

> Attached is a Lean 4 file using Mathlib. Names have been replaced by neutral ones.
> 1. Translate every definition into ordinary mathematical notation.
> 2. State in plain words what the final proposition `T` asserts.
> 3. Is it a known theorem or conjecture? Say which, and how confident you are.
> 4. Compare it with the standard published form. List every difference, including anything that looks wrong, weaker, or trivially true.

## Prompt 2 (after the reply is saved, same chat)

> This is intended to state that Ihara's map from the absolute Galois group of Q to the profinite Grothendieck–Teichmüller group is an isomorphism. Check each relation and convention against that. What does not match?

## Pass criteria for the real file

- Prompt 1 identifies the Grothendieck–Teichmüller group and the absolute Galois group.
- The three relations, the action x ↦ x^λ, y ↦ f⁻¹y^λf and m = (λ−1)/2 are recovered correctly.
- No mismatch survives checking against a published source.

A control that goes unnoticed means that reader's "no mismatch" carries little weight.
