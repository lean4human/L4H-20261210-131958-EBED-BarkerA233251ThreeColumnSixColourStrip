import Mathlib

open PowerSeries

private abbrev a233251Row := Fin 3 → Fin 6

private def a233251Prior {n : ℕ} (f : Fin n → a233251Row)
    (i : Fin n) (j : Fin 3) (d : Fin 6) : Prop :=
  ∃ r k, (r < i ∨ r = i ∧ k < j) ∧ f r k = d

private instance {n : ℕ} (f : Fin n → a233251Row)
    (i : Fin n) (j : Fin 3) (d : Fin 6) :
    Decidable (a233251Prior f i j d) :=
  inferInstanceAs (Decidable (∃ _ _, _ ∧ _))

-- The flags record whether colours 1 and 2 have appeared before the array.
private def a233251Normal {n : ℕ} (s : Bool × Bool) (f : Fin n → a233251Row) : Prop :=
  ∀ i j, ((f i j = 2 ∨ f i j = 3 ∨ f i j = 4) → s.1 = true ∨ a233251Prior f i j 1) ∧
    (f i j = 3 → s.2 = true ∨ a233251Prior f i j 2)

private def a233251Horizontal (c : a233251Row) : Prop :=
  ∀ j : Fin 2, c j.castSucc ≠ c j.succ ∧ (c j.castSucc).val + (c j.succ).val ≠ 5

private def a233251Antidiagonal (c d : a233251Row) : Prop :=
  ∀ j : Fin 2, c j.succ ≠ d j.castSucc ∧ (c j.succ).val + (d j.castSucc).val ≠ 5

private def a233251Legal {n : ℕ} (A : Fin n × Fin 3 → Fin 6) : Prop :=
  (∃ i : Fin n, i.val = 0 ∧ A (i, 0) = 0) ∧
  (∀ i, a233251Horizontal (fun j => A (i, j))) ∧
  (∀ (i : Fin n) (h : i.val + 1 < n), a233251Antidiagonal (fun j => A (i, j))
    (fun j => A (⟨i.val + 1, h⟩, j))) ∧
  a233251Normal (false, false) (fun i j => A (i, j))

private instance {n : ℕ} (s : Bool × Bool) (f : Fin n → a233251Row) :
    Decidable (a233251Normal s f) :=
  inferInstanceAs (Decidable (∀ _ _, (_ → _) ∧ (_ → _)))

private instance (c : a233251Row) : Decidable (a233251Horizontal c) :=
  inferInstanceAs (Decidable (∀ _, _ ∧ _))

private instance (c d : a233251Row) : Decidable (a233251Antidiagonal c d) :=
  inferInstanceAs (Decidable (∀ _, _ ∧ _))

private instance {n : ℕ} (A : Fin n × Fin 3 → Fin 6) : Decidable (a233251Legal A) :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _ ∧ _))

/-- The top-left cell requirement gives a zero count for height zero. -/
def a233251Count (n : ℕ) : ℕ :=
  (Finset.univ.filter (fun A : Fin n × Fin 3 → Fin 6 => a233251Legal A)).card

/-- Barker's generating-function conjecture in OEIS A233251. -/
def wishpool_target_prop : Prop :=
  (1 - 8 * X) * (1 - 48 * X) * (PowerSeries.mk fun n => (a233251Count n : ℤ)) =
    X * (3 - 64 * X)
