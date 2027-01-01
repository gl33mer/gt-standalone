import Mathlib

noncomputable section
namespace X
open ProfiniteGrp

def Cpl (G : Type) [Group G] : Type := ProfiniteCompletion.completion (GrpCat.of G)

section
variable (G : Type) [Group G]
instance : Group (Cpl G) := inferInstanceAs (Group (ProfiniteCompletion.completion (GrpCat.of G)))
instance : TopologicalSpace (Cpl G) :=
  inferInstanceAs (TopologicalSpace (ProfiniteCompletion.completion (GrpCat.of G)))
instance : IsTopologicalGroup (Cpl G) :=
  inferInstanceAs (IsTopologicalGroup (ProfiniteCompletion.completion (GrpCat.of G)))
instance : CompactSpace (Cpl G) :=
  inferInstanceAs (CompactSpace (ProfiniteCompletion.completion (GrpCat.of G)))
instance : TotallyDisconnectedSpace (Cpl G) :=
  inferInstanceAs (TotallyDisconnectedSpace (ProfiniteCompletion.completion (GrpCat.of G)))
instance : T2Space (Cpl G) :=
  inferInstanceAs (T2Space (ProfiniteCompletion.completion (GrpCat.of G)))
end

def Cpl.of {G : Type} [Group G] : G →* Cpl G := (ProfiniteCompletion.eta (GrpCat.of G)).hom

section
variable {G : Type} [Group G] {P : Type} [Group P] [TopologicalSpace P] [IsTopologicalGroup P]
  [CompactSpace P] [TotallyDisconnectedSpace P]

def Cpl.lift (f : G →* P) : Cpl G →ₜ* P :=
  (ProfiniteCompletion.lift (G := GrpCat.of G) (P := ProfiniteGrp.of P) (GrpCat.ofHom f)).hom

theorem Cpl.lift_of (f : G →* P) (g : G) : Cpl.lift f (Cpl.of g) = f g :=
  congrArg (fun h => h.hom g)
    (ProfiniteCompletion.lift_eta (G := GrpCat.of G) (P := ProfiniteGrp.of P) (GrpCat.ofHom f))

theorem Cpl.dense : DenseRange (Cpl.of : G → Cpl G) := ProfiniteCompletion.denseRange (GrpCat.of G)

abbrev Z1 : Type := Cpl (Multiplicative ℤ)

def pw (g : P) (m : Z1) : P := Cpl.lift (zpowersHom P g) m

def pw2 (g : P) (m : Z1) : P := pw g m * pw g m * g

abbrev A : Type := Cpl (FreeGroup (Fin 2))
def a1 : A := Cpl.of (FreeGroup.of 0)
def a2 : A := Cpl.of (FreeGroup.of 1)

def ev (a b : P) : A →ₜ* P := Cpl.lift (FreeGroup.lift ![a, b])
end

def rels (n : ℕ) : Set (FreeGroup (Fin n)) :=
  {r | ∃ i j : Fin n, (i.1 + 1 = j.1 ∧
      r = .of i * .of j * .of i * (.of j * .of i * .of j)⁻¹) ∨
    (i.1 + 1 < j.1 ∧ r = .of i * .of j * (.of j * .of i)⁻¹)}

abbrev Gp (n : ℕ) : Type := PresentedGroup (rels n)

def gen (i : Fin 3) : Cpl (Gp 3) := Cpl.of (PresentedGroup.of i)
def b1 := gen 0 ^ 2
def b2 := gen 1 ^ 2
def b6 := gen 2 ^ 2
def b4 := gen 1 * b1 * (gen 1)⁻¹
def b5 := gen 2 * b2 * (gen 2)⁻¹

def phi (m : Z1) (f : A) : A →ₜ* A := ev (pw2 a1 m) (f⁻¹ * pw2 a2 m * f)

structure C1 (m : Z1) (f : A) : Prop where
  h1 : f ∈ (commutator A).topologicalClosure
  h2 : f * ev a2 a1 f = 1
  h3 : ev (a1 * a2)⁻¹ a1 f * pw (a1 * a2)⁻¹ m * ev a2 (a1 * a2)⁻¹ f * pw a2 m * f * pw a1 m = 1
  h4 : ev b1 (b2 * b5) f * ev (b4 * b2) b6 f =
    ev b2 b6 f * ev (b1 * b4) (b5 * b6) f * ev b1 b2 f
  h5 : Function.Bijective (phi m f)

abbrev K : Type := AlgebraicClosure (RatFunc ℚ)
abbrev G0 : Type := K ≃ₐ[RatFunc ℚ] K
def u0 : K := algebraMap (RatFunc ℚ) K RatFunc.X
abbrev L : Type := algebraicClosure ℚ K

def G1 : Subgroup G0 where
  carrier := {a | ∀ c : L, a c = c}
  one_mem' := fun _ => rfl
  mul_mem' := fun {a b} ha hb c => by simp [ha c, hb c]
  inv_mem' := fun {a} ha c => by
    have := ha c
    exact (AlgEquiv.symm_apply_eq a).2 this.symm

def D1 (V : ValuationSubring K) : Set G1 :=
  {a | ∀ v ∈ V, V.valuation (a.1 v - v) < 1}

def D2 (V : ValuationSubring K) : Prop := ∀ c : L, (c : K) ∈ V

def N1 : Subgroup G1 :=
  (Subgroup.closure (⋃ V ∈ {V : ValuationSubring K | D2 V ∧ V.valuation u0 = 1 ∧
    V.valuation (1 - u0) = 1}, D1 V)).topologicalClosure

def D3 (j : L →+* ℂ) (π : G1 →ₜ* A) (u : K) (g : A) : Prop :=
  (∃ V : ValuationSubring K, D2 V ∧ V.valuation u < 1 ∧ π '' D1 V = Set.range (pw g)) ∧
  ∀ a : G1, π a = g → ∀ (N : ℕ) (r : K) (z : L), 0 < N → r ^ N = u →
    j z = Complex.exp (2 * Real.pi * Complex.I / N) → a.1 r = z * r

def D4 (π : G1 →ₜ* A) (σ : L ≃ₐ[ℚ] L) (e : A → A) : Prop :=
  ∃ a : G0, (∀ c : L, a c = σ c) ∧ ∀ g g' : G1, g'.1 = a * g.1 * a⁻¹ → π g' = e (π g)

structure D5 (j : L →+* ℂ) (π : G1 →ₜ* A) : Prop where
  n0 : Function.Surjective π
  n1 : π.toMonoidHom.ker = N1
  m0 : D3 j π u0 a1
  m1 : D3 j π (1 - u0) a2
  m2 : ∀ σ : L ≃ₐ[ℚ] L, (∀ c, j (σ c) = starRingEnd ℂ (j c)) → D4 π σ (ev a1⁻¹ a2⁻¹)

def T0 : Prop :=
  ∀ j : L →+* ℂ, ∃ π : G1 →ₜ* A, D5 j π ∧
    (∀ σ, ∃! s : Z1 × A, C1 s.1 s.2 ∧ D4 π σ (phi s.1 s.2)) ∧
    (∀ m f, C1 m f → ∃! σ, D4 π σ (phi m f))

def T : Prop := ∀ j : L →+* ℂ, (∃ π, D5 j π) ∧ ∀ π, D5 j π → ∃ s : (L ≃ₐ[ℚ] L) → Z1 × A,
  Set.BijOn s Set.univ {p | C1 p.1 p.2} ∧ (∀ σ, D4 π σ (phi (s σ).1 (s σ).2)) ∧ Continuous s ∧
  (∀ σ τ, phi (s (σ * τ)).1 (s (σ * τ)).2 = (phi (s σ).1 (s σ).2).comp (phi (s τ).1 (s τ).2)) ∧
  ∀ σ (N k : ℕ) (z : L), 0 < N → z ^ N = 1 →
    (∃ w : Z1, (s σ).1 = Cpl.of (Multiplicative.ofAdd (k : ℤ)) * w ^ N) → σ z = z ^ (2 * k + 1)

end X
