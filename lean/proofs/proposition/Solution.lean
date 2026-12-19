import Mathlib
import Target

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  let U : Matrix (Fin 2) (Fin 2) ℂ := fun i k => if i = k then 1 else 0
  let A : Matrix (Fin 2) (Fin 2) ℂ := fun i j =>
    if i = 0 ∧ j = 1 then (3 : ℂ) / 5
    else if i = 1 ∧ j = 0 then (4 : ℂ) / 5
    else 0
  have hU : ∀ i j : Fin 2, Finset.univ.sum (fun k : Fin 2 => U i k * star (U j k)) =
      (if i = j then 1 else 0) := by
    intro i j
    fin_cases i <;> fin_cases j <;> simp [U]
  have hA : ∀ i j : Fin 2, i ≠ j →
      Complex.normSq (A i j) + Complex.normSq (A j i) = 1 := by
    intro i j hij
    fin_cases i <;> fin_cases j
    · exact absurd rfl hij
    · norm_num [A, Complex.normSq_apply]
    · norm_num [A, Complex.normSq_apply]
    · exact absurd rfl hij
  rcases h 2 (by norm_num) U A hU hA with ⟨effects, hpos, _, hdiag, hoff⟩
  let M : Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) ℂ := effects (some (0, 1))
  have hM_herm : ∀ x y, M x y = star (M y x) := (hpos (some (0, 1))).1.1
  have hM_psd : ∀ vector : Fin 2 × Fin 2 → ℂ,
      0 ≤ Complex.re (Finset.univ.sum fun x =>
        Finset.univ.sum fun y => star (vector x) * M x y * vector y) :=
    (hpos (some (0, 1))).1.2
  have hP_psd : ∀ vector : Fin 2 × Fin 2 → ℂ,
      0 ≤ Complex.re (Finset.univ.sum fun x =>
        Finset.univ.sum fun y => star (vector x) * M (y.1, x.2) (x.1, y.2) * vector y) :=
    (hpos (some (0, 1))).2.2
  have h00_re : (M (0, 0) (0, 0)).re = 0 := by
    have h0 := hoff (0, 1) (0, 0) (by decide)
    simpa [M, U, Fintype.sum_prod_type, Fin.sum_univ_two] using h0
  have h11_re : (M (1, 1) (1, 1)).re = 0 := by
    have h0 := hoff (0, 1) (1, 1) (by decide)
    simpa [M, U, Fintype.sum_prod_type, Fin.sum_univ_two] using h0
  have h00 : M (0, 0) (0, 0) = 0 := by
    have hh := hM_herm (0, 0) (0, 0)
    have him : (M (0, 0) (0, 0)).im = 0 := by
      have h1 := congrArg Complex.im hh
      simp at h1
      linarith
    exact Complex.ext h00_re him
  have h11 : M (1, 1) (1, 1) = 0 := by
    have hh := hM_herm (1, 1) (1, 1)
    have him : (M (1, 1) (1, 1)).im = 0 := by
      have h1 := congrArg Complex.im hh
      simp at h1
      linarith
    exact Complex.ext h11_re him
  let z : ℂ := M (0, 1) (1, 0)
  have h10_01_eq : M (1, 0) (0, 1) = star z := hM_herm (1, 0) (0, 1)
  have hz : z = 0 := by
    let v : Fin 2 × Fin 2 → ℂ := fun p =>
      if p = (0, 0) then -star z else if p = (1, 1) then 1 else 0
    have hv := hP_psd v
    simp only [Fintype.sum_prod_type, Fin.sum_univ_two, v] at hv
    simp only [Prod.mk.injEq, zero_ne_one, one_ne_zero,
      and_self, and_false, false_and, ↓reduceIte, star_zero, zero_mul, mul_zero,
      add_zero, zero_add, star_one, one_mul, mul_one, star_neg, star_star,
      h00, h11, h10_01_eq] at hv
    change 0 ≤ Complex.re (-z * star z + z * -star z) at hv
    simp only [neg_mul, mul_neg, Complex.add_re, Complex.neg_re, Complex.mul_re,
      Complex.star_def, Complex.conj_re, Complex.conj_im] at hv
    have hre : z.re = 0 := by nlinarith
    have him : z.im = 0 := by nlinarith
    exact Complex.ext hre him
  have h01_10 : M (0, 1) (1, 0) = 0 := hz
  have h10_01 : M (1, 0) (0, 1) = 0 := by rw [h10_01_eq, hz, star_zero]
  have h01_nn : 0 ≤ (M (0, 1) (0, 1)).re := by
    have hv := hM_psd (fun p => if p = (0, 1) then 1 else 0)
    simpa [Fintype.sum_prod_type, Fin.sum_univ_two] using hv
  have h10_nn : 0 ≤ (M (1, 0) (1, 0)).re := by
    have hv := hM_psd (fun p => if p = (1, 0) then 1 else 0)
    simpa [Fintype.sum_prod_type, Fin.sum_univ_two] using hv
  have h_10_zero :
      (16 / 25 : ℝ) * (M (0, 1) (0, 1)).re + (9 / 25 : ℝ) * (M (1, 0) (1, 0)).re = 0 := by
    have h0 := hoff (0, 1) (1, 0) (by decide)
    simp only [Fintype.sum_prod_type, Fin.sum_univ_two] at h0
    simp only [M, A, Prod.mk.injEq, zero_ne_one, one_ne_zero,
      and_self, and_false, false_and, ↓reduceIte, not_lt_zero, Fin.isValue,
      zero_mul, mul_zero, add_zero, zero_add, mul_one, h01_10, h10_01] at h0
    norm_num [Complex.add_re, Complex.mul_re, Complex.div_re, Complex.star_def,
      Complex.conj_re, Complex.conj_im] at h0
    linarith
  have h01_re : (M (0, 1) (0, 1)).re = 0 := by linarith
  have h10_re : (M (1, 0) (1, 0)).re = 0 := by linarith
  have h_01_pos :
      0 < (9 / 25 : ℝ) * (M (0, 1) (0, 1)).re + (16 / 25 : ℝ) * (M (1, 0) (1, 0)).re := by
    have h0 := hdiag (0, 1)
    simp only [Fintype.sum_prod_type, Fin.sum_univ_two] at h0
    simp only [M, A, Prod.mk.injEq, zero_ne_one, one_ne_zero,
      and_self, and_false, false_and, ↓reduceIte, Fin.isValue, Fin.zero_lt_one,
      zero_mul, mul_zero, add_zero, zero_add, mul_one, h01_10, h10_01] at h0
    norm_num [Complex.add_re, Complex.mul_re, Complex.div_re, Complex.star_def,
      Complex.conj_re, Complex.conj_im] at h0
    linarith
  linarith
