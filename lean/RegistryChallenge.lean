module

/-
RegistryChallenge.lean — standalone Palomar registry Challenge module for
"The Matsaev (1971) conjecture is false for every p ≠ 2" (version 2.00).

Contains only the definitions from `Matsaev/Defs/Scalar.lean`, `Matsaev/Defs/Spaces.lean`,
and `Matsaev/Defs/Conjecture.lean` needed to state the paper's eight distinct headline
results (`matsaev_conjecture_false_Lp`, `theorem_A`, `theorem_A_explicit`,
`theorem_A_explicit_dual`, `theorem_3_6_complex`, `theorem_B`, `corollary_5_1`, `remark_5_2`).

Copyright (C) Dave Goel 2026--now. Licensed under the Apache License 2.0; see LICENSE.
-/

public import Mathlib.Algebra.Polynomial.AlgebraMap
public import Mathlib.Analysis.CStarAlgebra.Classes
public import Mathlib.Analysis.Normed.Lp.Matrix
public import Mathlib.Analysis.Normed.Lp.PiLp
public import Mathlib.Analysis.Normed.Lp.lpSpace
public import Mathlib.Analysis.Normed.Operator.NormedSpace
public import Mathlib.Analysis.RCLike.Basic
public import Mathlib.Analysis.SpecialFunctions.Pow.Real
public import Mathlib.Basic.Sign.Basic
public import Mathlib.LinearAlgebra.Matrix.Notation
public import Mathlib.MeasureTheory.Function.LpSpace.Basic
public import Mathlib.Topology.Algebra.Module.FiniteDimension

@[expose] public section
set_option backward.proofsInPublic true

namespace Matsaev

open Real
open scoped ENNReal
open Polynomial

/-- The paper's `φ(y) = sgn y · |y|^(p-1)` (Section 2, notation), one coordinate. -/
noncomputable def phi (p y : ℝ) : ℝ := (SignType.sign y : ℝ) * |y| ^ (p - 1)

/-- The paper's `Q(w) = ⟨φ(w), Jw⟩ / ‖w‖_p^p` (Section 3, before Lemma 3.4) for `w = (u, v)`. -/
noncomputable def Qf (p u v : ℝ) : ℝ := (phi p u * v - phi p v * u) / (|u| ^ p + |v| ^ p)

/-- The paper's `D_* := max_{w ≠ 0} Q(w)` (Lemma 3.4, `lem:N1`), defined as the supremum of `Q` over `ℝ² \ {0}`. -/
noncomputable def Dstar (p : ℝ) : ℝ := sSup {q : ℝ | ∃ u v : ℝ, (u, v) ≠ (0, 0) ∧ Qf p u v = q}

/-- The rotation `J = [[0, 1], [-1, 0]]`: `J (u, v) = (v, -u)`. Over any commutative ring. -/
def Jmat {R : Type*} [CommRing R] : Matrix (Fin 2) (Fin 2) R := !![0, 1; -1, 0]

/-- The paper's `K_* = ½ (J - D_* I)` (Lemma 4.1, `lem:TK`). -/
noncomputable def Kstar (p : ℝ) : Matrix (Fin 2) (Fin 2) ℝ := (1 / 2 : ℝ) • (Jmat - Dstar p • (1 : Matrix (Fin 2) (Fin 2) ℝ))

/-- The rotation `R_θ = exp(θ J) = cos θ · I + sin θ · J`. -/
noncomputable def Rot (θ : ℝ) : Matrix (Fin 2) (Fin 2) ℝ :=
  Real.cos θ • (1 : Matrix (Fin 2) (Fin 2) ℝ) + Real.sin θ • Jmat

/-- The paper's `T_ε = exp(ε K_*) J = e^(-ε D_*/2) R_(ε/2) J` (Lemma 4.1, `lem:TK`). -/
noncomputable def Teps (p ε : ℝ) : Matrix (Fin 2) (Fin 2) ℝ :=
  Real.exp (-(ε * Dstar p / 2)) • Rot (ε / 2) * Jmat

section Matrices

variable {𝕜 : Type*} [RCLike 𝕜]

/-- The operator `x ↦ A x` of a square matrix on `ℓ^p_n = WithLp p (n → 𝕜)`. -/
noncomputable def matOp (p : ℝ≥0∞) [Fact (1 ≤ p)] {n : Type*} [Fintype n] [DecidableEq n] (A : Matrix n n 𝕜) :
    WithLp p (n → 𝕜) →L[𝕜] WithLp p (n → 𝕜) :=
  LinearMap.toContinuousLinearMap (Matrix.toLpLin p p A)

/-- The paper's `‖A‖_{ℓ^p_n → ℓ^p_n}`: Mathlib's operator norm of `matOp p A`. -/
noncomputable def matNorm (p : ℝ≥0∞) [Fact (1 ≤ p)] {n : Type*} [Fintype n] [DecidableEq n] (A : Matrix n n 𝕜) : ℝ :=
  ‖matOp p A‖

end Matrices

section Shift

/-- The right shift of a sequence: `(shiftSeq x) 0 = 0`, `(shiftSeq x) (n + 1) = x n`. -/
def shiftSeq {E : Type*} [Zero E] (x : ℕ → E) : ℕ → E
  | 0 => 0
  | n + 1 => x n

theorem shiftSeq_add {E : Type*} [AddZeroClass E] (x y : ℕ → E) : shiftSeq (x + y) = shiftSeq x + shiftSeq y := by
  funext n
  cases n
  · simp [shiftSeq]
  · rfl

theorem shiftSeq_smul {R E : Type*} [Zero E] [SMulZeroClass R E] (c : R) (x : ℕ → E) :
    shiftSeq (c • x) = c • shiftSeq x := by
  funext n
  cases n
  · simp [shiftSeq]
  · rfl

variable {𝕜 : Type*} [RCLike 𝕜]

theorem memℓp_shiftSeq (p : ℝ≥0∞) {x : ℕ → 𝕜} (hx : Memℓp x p) : Memℓp (shiftSeq x) p := by
  obtain (rfl | rfl | hp) := p.trichotomy
  · rw [memℓp_zero_iff] at hx ⊢
    refine ((hx.image Nat.succ).union (Set.finite_singleton 0)).subset ?_
    intro n hn
    cases n with
    | zero => exact Or.inr rfl
    | succ k => exact Or.inl ⟨k, hn, rfl⟩
  · rw [memℓp_infty_iff] at hx ⊢
    obtain ⟨C, hC⟩ := hx
    refine ⟨max C 0, ?_⟩
    rintro _ ⟨n, rfl⟩
    cases n with
    | zero => simp [shiftSeq]
    | succ k => exact le_max_of_le_left (hC ⟨k, rfl⟩)
  · rw [memℓp_gen_iff hp] at hx ⊢
    rw [← summable_nat_add_iff 1]
    simpa [shiftSeq] using hx

/-- The right shift as a linear map on `ℓ^p(ℕ)`. -/
noncomputable def shiftLin (p : ℝ≥0∞) (𝕜 : Type*) [RCLike 𝕜] :
    lp (fun _ : ℕ => 𝕜) p →ₗ[𝕜] lp (fun _ : ℕ => 𝕜) p where
  toFun x := ⟨shiftSeq (x : ℕ → 𝕜), memℓp_shiftSeq p (lp.memℓp x)⟩
  map_add' x y := by
    apply Subtype.ext
    change shiftSeq (⇑(x + y)) = shiftSeq ⇑x + shiftSeq ⇑y
    rw [lp.coeFn_add]
    exact shiftSeq_add _ _
  map_smul' c x := by
    apply Subtype.ext
    change shiftSeq (⇑(c • x)) = c • shiftSeq ⇑x
    rw [lp.coeFn_smul]
    exact shiftSeq_smul _ _

theorem shiftLin_apply_zero (p : ℝ≥0∞) (x : lp (fun _ : ℕ => 𝕜) p) : shiftLin p 𝕜 x 0 = 0 := rfl

theorem shiftLin_apply_succ (p : ℝ≥0∞) (x : lp (fun _ : ℕ => 𝕜) p) (n : ℕ) : shiftLin p 𝕜 x (n + 1) = x n := rfl

theorem norm_shiftLin_le (p : ℝ≥0∞) [Fact (1 ≤ p)] (x : lp (fun _ : ℕ => 𝕜) p) : ‖shiftLin p 𝕜 x‖ ≤ ‖x‖ := by
  obtain (hp0 | rfl | hp) := p.trichotomy
  · exact absurd (hp0 ▸ (Fact.out : (1 : ℝ≥0∞) ≤ p)) (by simp)
  · refine lp.norm_le_of_forall_le (norm_nonneg _) fun n => ?_
    cases n with
    | zero => simp [shiftLin_apply_zero]
    | succ k => rw [shiftLin_apply_succ]; exact lp.norm_apply_le_norm ENNReal.top_ne_zero x k
  · refine lp.norm_le_of_tsum_le hp (norm_nonneg _) ?_
    have hs : Summable fun n => ‖shiftLin p 𝕜 x n‖ ^ p.toReal := (lp.memℓp (shiftLin p 𝕜 x)).summable hp
    rw [hs.tsum_eq_zero_add, lp.norm_rpow_eq_tsum hp x]
    simp [shiftLin_apply_zero, shiftLin_apply_succ, Real.zero_rpow hp.ne']

/-- The paper's right shift `S` on `ℓ^p(ℕ)` (Section 1), as a continuous linear map. -/
noncomputable def shiftOp (p : ℝ≥0∞) [Fact (1 ≤ p)] (𝕜 : Type*) [RCLike 𝕜] :
    lp (fun _ : ℕ => 𝕜) p →L[𝕜] lp (fun _ : ℕ => 𝕜) p :=
  (shiftLin p 𝕜).mkContinuous 1 fun x => by simpa using norm_shiftLin_le p x

/-- The paper's `‖P(S)‖_{ℓ^p → ℓ^p}`: Mathlib's operator norm of `P(S) = Polynomial.aeval S P`. -/
noncomputable def shiftNorm (p : ℝ≥0∞) [Fact (1 ≤ p)] (𝕜 : Type*) [RCLike 𝕜] (P : 𝕜[X]) : ℝ :=
  ‖Polynomial.aeval (shiftOp p 𝕜) P‖

end Shift

/-- The paper's polynomial `P_a(z) = 1 + a z - B z²` (Theorem A). -/
noncomputable def Pa {𝕜 : Type*} [RCLike 𝕜] (a B : 𝕜) : 𝕜[X] := 1 + C a * X - C B * X ^ 2

section ConjectureDef
attribute [-instance] instCommCStarAlgebraComplex

/-- **Matsaev's conjecture** (1971) at the exponent `p`, as in the literature (eq. `eq:matsaev`). -/
def MatsaevConjecture (p : ℝ≥0∞) [Fact (1 ≤ p)] : Prop :=
  ∀ (Ω : Type) [MeasurableSpace Ω] (μ : MeasureTheory.Measure Ω)
    (T : MeasureTheory.Lp ℂ p μ →L[ℂ] MeasureTheory.Lp ℂ p μ),
    ‖T‖ ≤ 1 → ∀ P : ℂ[X], ‖Polynomial.aeval T P‖ ≤ shiftNorm p ℂ P

end ConjectureDef

end Matsaev

namespace Matsaev.Paper

open Matsaev
open scoped ENNReal Matrix
open Polynomial

/-- **Theorem 3.6** (`thm:SJ`), complex spaces. -/
theorem theorem_3_6_complex (p : ℝ≥0∞) [Fact (1 ≤ p)] (hp : 1 < p) (hptop : p ≠ ⊤) (hp2 : p ≠ 2) (B : ℝ)
    (hB : 0 < B) :
    ∃ a₀ : ℝ, 0 < a₀ ∧ ∀ a : ℝ, 0 ≤ a → a < a₀ →
      shiftNorm p ℂ (Pa (a : ℂ) (B : ℂ)) = matNorm p (aeval (Jmat : Matrix (Fin 2) (Fin 2) ℂ) (Pa (a : ℂ) (B : ℂ))) := by sorry

/-- **Theorem A** (`thm:A`), explicit form for `p > 2`. -/
theorem theorem_A_explicit (p : ℝ≥0∞) [Fact (1 ≤ p)] (hp : 2 < p) (hptop : p ≠ ⊤) (B : ℝ) (hB : 1 < B) :
    ∃ a₀ : ℝ, 0 < a₀ ∧ ∀ a : ℝ, 0 < a → a < a₀ → ∃ ε₀ : ℝ, 0 < ε₀ ∧ ∀ ε : ℝ, 0 < ε → ε < ε₀ →
      (matNorm p (Teps p.toReal ε) ≤ 1 ∧ shiftNorm p ℝ (Pa a B) < matNorm p (aeval (Teps p.toReal ε) (Pa a B))) ∧
      (matNorm p ((Teps p.toReal ε).map (algebraMap ℝ ℂ)) ≤ 1 ∧
        shiftNorm p ℂ (Pa (a : ℂ) (B : ℂ)) <
          matNorm p (aeval ((Teps p.toReal ε).map (algebraMap ℝ ℂ)) (Pa (a : ℂ) (B : ℂ)))) := by sorry

/-- **Theorem A** (`thm:A`), explicit form for `1 < p < 2`. -/
theorem theorem_A_explicit_dual (p q : ℝ≥0∞) [Fact (1 ≤ p)] (hpq : p.toReal.HolderConjugate q.toReal)
    (hp : p < 2) (B : ℝ) (hB : 1 < B) :
    ∃ a₀ : ℝ, 0 < a₀ ∧ ∀ a : ℝ, 0 < a → a < a₀ → ∃ ε₀ : ℝ, 0 < ε₀ ∧ ∀ ε : ℝ, 0 < ε → ε < ε₀ →
      (matNorm p (Teps q.toReal ε)ᵀ ≤ 1 ∧ shiftNorm p ℝ (Pa a B) < matNorm p (aeval (Teps q.toReal ε)ᵀ (Pa a B))) ∧
      (matNorm p ((Teps q.toReal ε)ᵀ.map (algebraMap ℝ ℂ)) ≤ 1 ∧
        shiftNorm p ℂ (Pa (a : ℂ) (B : ℂ)) <
          matNorm p (aeval ((Teps q.toReal ε)ᵀ.map (algebraMap ℝ ℂ)) (Pa (a : ℂ) (B : ℂ)))) := by sorry

/-- **Theorem A** (`thm:A`), complex `ℓ^p` (Matsaev's setting). -/
theorem theorem_A (p : ℝ≥0∞) [Fact (1 ≤ p)] (hp : 1 < p) (hptop : p ≠ ⊤) (hp2 : p ≠ 2) (B : ℝ) (hB : 1 < B) :
    ∃ a₀ : ℝ, 0 < a₀ ∧ ∀ a : ℝ, 0 < a → a < a₀ → ∃ T : Matrix (Fin 2) (Fin 2) ℝ,
      matNorm p (T.map (algebraMap ℝ ℂ)) ≤ 1 ∧
      shiftNorm p ℂ (Pa (a : ℂ) (B : ℂ)) < matNorm p (aeval (T.map (algebraMap ℝ ℂ)) (Pa (a : ℂ) (B : ℂ))) := by sorry

/-- **Matsaev's conjecture is false for every `p ∈ (1, ∞) \ {2}`** (eq. (1), general complex `L^p(μ)`). -/
theorem matsaev_conjecture_false_Lp (p : ℝ≥0∞) [Fact (1 ≤ p)] (hp : 1 < p) (hptop : p ≠ ⊤) (hp2 : p ≠ 2) :
    ¬ MatsaevConjecture p := by sorry

/-- **Theorem B** (`thm:B`): positive bound for complex quadratics with `|c₀| = |c₂|` on every `L^p(μ)` (`1 ≤ p ≤ ∞`). -/
theorem theorem_B (p : ℝ≥0∞) [Fact (1 ≤ p)] (c₀ c₁ c₂ : ℂ) (hc : ‖c₀‖ = ‖c₂‖) (Ω : Type*) [MeasurableSpace Ω]
    (μ : MeasureTheory.Measure Ω) (T : MeasureTheory.Lp ℂ p μ →L[ℂ] MeasureTheory.Lp ℂ p μ) (hT : ‖T‖ ≤ 1) :
    ‖aeval T (C c₀ + C c₁ * X + C c₂ * X ^ 2)‖ ≤ shiftNorm p ℂ (C c₀ + C c₁ * X + C c₂ * X ^ 2) := by sorry

/-- **Corollary 5.1** (`cor:exactB`): exact `2 × 2` matrix norm formula for `‖P(S)‖_p`. -/
theorem corollary_5_1 (p : ℝ≥0∞) [Fact (1 ≤ p)] (c₀ c₁ c₂ ζ : ℂ) (hc : ‖c₀‖ = ‖c₂‖) (hpos : 0 < ‖c₀‖)
    (hζ1 : ‖ζ‖ = 1) (hζ : ζ ^ 2 = -c₂ / c₀) :
    shiftNorm p ℂ (C c₀ + C c₁ * X + C c₂ * X ^ 2) =
        matNorm p (aeval ((starRingEnd ℂ) ζ • (Jmat : Matrix (Fin 2) (Fin 2) ℂ)) (C c₀ + C c₁ * X + C c₂ * X ^ 2)) ∧
      IsGreatest {r : ℝ | ∃ μ : ℂ, ‖μ‖ = 1 ∧
          r = matNorm p (aeval (μ • (Jmat : Matrix (Fin 2) (Fin 2) ℂ)) (C c₀ + C c₁ * X + C c₂ * X ^ 2))}
        (shiftNorm p ℂ (C c₀ + C c₁ * X + C c₂ * X ^ 2)) := by sorry

/-- **Remark 5.2** (`rem:triv`): strictness of Theorem B over the trivial bound `∑ |c_k|`. -/
theorem remark_5_2 (p : ℝ≥0∞) [Fact (1 ≤ p)] (hp : 1 < p) (hptop : p ≠ ⊤) (α : ℝ) (hα : α ≠ 0) :
    shiftNorm p ℂ (Pa (α : ℂ) 1) =
        matNorm p (((2 : ℝ) • (1 : Matrix (Fin 2) (Fin 2) ℝ) + α • Jmat).map (algebraMap ℝ ℂ)) ∧
      shiftNorm p ℂ (Pa (α : ℂ) 1) < 2 + |α| := by sorry

end Matsaev.Paper
