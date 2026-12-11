import Mathlib

def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 2 ≤ n →
    let Index := Fin n × Fin n
    let ket : Index → Index → ℂ :=
      fun label coord => if coord = label then 1 else 0
    let expectation : Matrix Index Index ℂ → (Index → ℂ) → ℂ :=
      fun operator vector =>
        Finset.univ.sum fun x =>
          Finset.univ.sum fun y => star (vector x) * operator x y * vector y
    let positive : Matrix Index Index ℂ → Prop :=
      fun operator =>
        (∀ x y, operator x y = star (operator y x)) ∧
          (∀ vector, 0 ≤ Complex.re (expectation operator vector))
    let partialTranspose : Matrix Index Index ℂ → Matrix Index Index ℂ :=
      fun operator x y => operator (y.1, x.2) (x.1, y.2)
    ∀ U A : Matrix (Fin n) (Fin n) ℂ,
      (∀ i j, Finset.univ.sum (fun k => U i k * star (U j k)) =
        (if i = j then 1 else 0)) →
      (∀ i j, i ≠ j → Complex.normSq (A i j) + Complex.normSq (A j i) = 1) →
      let state : Index → Index → ℂ :=
        fun label coord =>
          let i := label.1
          let j := label.2
          if i = j then
            Finset.univ.sum fun k : Fin n => U i k * ket (k, k) coord
          else if i < j then
            A i j * ket (i, j) coord + star (A j i) * ket (j, i) coord
          else
            A i j * ket (j, i) coord - star (A j i) * ket (i, j) coord
      ∃ effects : Option Index → Matrix Index Index ℂ,
        (∀ outcome, positive (effects outcome) ∧ positive (partialTranspose (effects outcome))) ∧
        (∀ x y : Index, Finset.univ.sum (fun outcome => effects outcome x y) =
          (if x = y then 1 else 0)) ∧
        (∀ label : Index, 0 < Complex.re (expectation (effects (some label)) (state label))) ∧
        (∀ label input : Index, label ≠ input →
          Complex.re (expectation (effects (some label)) (state input)) = 0)
