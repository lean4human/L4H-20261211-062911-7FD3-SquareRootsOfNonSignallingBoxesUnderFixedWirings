import Mathlib

def wishpool_target_prop : Prop :=
  let Box := Fin 2 → Fin 2 → Fin 2 → Fin 2 → ℝ
  let Coordinates := Fin 64 → ℝ
  let bitIndex : Fin 2 → Fin 64 := fun bit =>
    ⟨bit.val, Nat.lt_trans bit.isLt (by decide)⟩
  let sumBits : (Fin 2 → ℝ) → ℝ := fun f => f 0 + f 1
  let inUnit : ℝ → Prop := fun p => 0 ≤ p ∧ p ≤ 1
  let isNonSignalling : Box → Prop := fun B =>
    (∀ a b x y, 0 ≤ B a b x y) ∧
    (∀ x y, sumBits (fun a => sumBits (fun b => B a b x y)) = 1) ∧
    (∀ a x, sumBits (fun b => B a b x 0) = sumBits (fun b => B a b x 1)) ∧
    (∀ b y, sumBits (fun a => B a b 0 y) = sumBits (fun a => B a b 1 y))
  let bitWeight : Fin 2 → ℝ → ℝ := fun bit p => if bit = 0 then 1 - p else p
  let withRandomInputs : Box → Fin 2 → Fin 2 → ℝ → ℝ → ℝ :=
    fun B a b u v =>
      sumBits (fun x => sumBits (fun y => B a b x y * bitWeight x u * bitWeight y v))
  let readInputRule := fun (z : Coordinates) (offset : Fin 64) (x c : Fin 2) =>
    z (offset + 2 * bitIndex x + bitIndex c)
  let readOutputRule := fun (z : Coordinates) (offset : Fin 64) (x c d : Fin 2) =>
    z (offset + 4 * bitIndex x + 2 * bitIndex c + bitIndex d)
  let readBox : Coordinates → Fin 64 → Box := fun z offset a b x y =>
    z (offset + 8 * bitIndex a + 4 * bitIndex b + 2 * bitIndex x + bitIndex y)
  let isRootData : Coordinates → Prop := fun z =>
    let f1 := readInputRule z 0
    let f2 := readInputRule z 4
    let g1 := readInputRule z 8
    let g2 := readInputRule z 12
    let f3 := readOutputRule z 16
    let g3 := readOutputRule z 24
    let P := readBox z 32
    let Q := readBox z 48
    let square : Box := fun a b x y =>
      sumBits (fun a1 => sumBits (fun a2 => sumBits (fun b1 => sumBits (fun b2 =>
        withRandomInputs Q a1 b1 (f1 x a2) (g1 y b2) *
        withRandomInputs Q a2 b2 (f2 x a1) (g2 y b1) *
        bitWeight a (f3 x a1 a2) * bitWeight b (g3 y b1 b2)))))
    (∀ x c, inUnit (f1 x c) ∧ inUnit (f2 x c) ∧ inUnit (g1 x c) ∧ inUnit (g2 x c)) ∧
    (∀ x c d, inUnit (f3 x c d) ∧ inUnit (g3 x c d)) ∧
    (∀ x, (f1 x 0 - f1 x 1) * (f2 x 0 - f2 x 1) = 0) ∧
    (∀ y, (g1 y 0 - g1 y 1) * (g2 y 0 - g2 y 1) = 0) ∧
    isNonSignalling P ∧ isNonSignalling Q ∧ square = P
  let RootSpec := MvPolynomial (Fin 64) ℚ × ℕ
  let Cell := Fin 64 → Sum RootSpec (Option RootSpec × Option RootSpec)
  let isRootAt : Coordinates → Fin 64 → RootSpec → ℝ → Prop :=
    fun z i spec r =>
      let evalAt : ℝ → ℝ := fun t =>
        MvPolynomial.eval₂ (Rat.castHom ℝ)
          (fun j => if j < i then z j else if j = i then t else 0) spec.1
      (∃ t, evalAt t ≠ 0) ∧ evalAt r = 0 ∧
        Set.ncard {t : ℝ | t < r ∧ evalAt t = 0} = spec.2
  let fitsCoordinate : Cell → Coordinates → Fin 64 → Prop := fun cell z i =>
    match cell i with
    | Sum.inl spec => isRootAt z i spec (z i)
    | Sum.inr (lower, upper) =>
        (match lower with
          | none => True
          | some spec => ∃ r, isRootAt z i spec r ∧ r < z i) ∧
        (match upper with
          | none => True
          | some spec => ∃ r, isRootAt z i spec r ∧ z i < r)
  ∃ cells : List Cell,
    (∀ cell ∈ cells, ∀ (z : Coordinates) (i : Fin 64),
      (∀ j, j < i → fitsCoordinate cell z j) →
        ∃ t : ℝ, fitsCoordinate cell (fun j => if j = i then t else z j) i) ∧
    ∀ z : Coordinates, isRootData z ↔ ∃ cell ∈ cells, ∀ i, fitsCoordinate cell z i
