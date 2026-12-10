import Mathlib

/-- The tag is true exactly for primed letters. -/
abbrev ThueMorseLikeCofinite.Letter (k : ℕ) := Fin k × Bool

/-- The unprimed zero. -/
def ThueMorseLikeCofinite.seed {k : ℕ} (hk : 2 ≤ k) : ThueMorseLikeCofinite.Letter k :=
  (⟨0, by omega⟩, false)

/-- The image of one letter under equation (1.1). -/
def ThueMorseLikeCofinite.substitute {k : ℕ} (hk : 2 ≤ k)
    (a : ThueMorseLikeCofinite.Letter k) : List (ThueMorseLikeCofinite.Letter k) :=
  if a.1.val = 0 then [a, (⟨1, by omega⟩, a.2)]
  else if h : a.1.val + 1 < k then [(⟨a.1.val + 1, h⟩, a.2)]
  else [(⟨0, by omega⟩, !a.2)]

/-- The binary projection in equation (1.2). -/
def ThueMorseLikeCofinite.projection {k : ℕ} (a : ThueMorseLikeCofinite.Letter k) : Bool :=
  if a.1.val = 0 then a.2 else !a.2

/-- Extend the substitution by concatenating the letter images. -/
def ThueMorseLikeCofinite.morphism {k : ℕ} (hk : 2 ≤ k)
    (w : List (ThueMorseLikeCofinite.Letter k)) : List (ThueMorseLikeCofinite.Letter k) :=
  w.flatMap (ThueMorseLikeCofinite.substitute hk)

/-- The j-th iterate starting from a single letter. -/
def ThueMorseLikeCofinite.iterate {k : ℕ} (hk : 2 ≤ k) :
    ℕ → ThueMorseLikeCofinite.Letter k → List (ThueMorseLikeCofinite.Letter k)
  | 0, a => [a]
  | j + 1, a => ThueMorseLikeCofinite.morphism hk (ThueMorseLikeCofinite.iterate hk j a)

/-- Read index i of the fixed point from the i-th iterate of the unprimed zero.
Each iterate has at least one more letter than the previous one. -/
def ThueMorseLikeCofinite.colourAt {k : ℕ} (hk : 2 ≤ k) (i : ℕ) : Option Bool :=
  ((ThueMorseLikeCofinite.iterate hk i (ThueMorseLikeCofinite.seed hk))[i]?).map
    ThueMorseLikeCofinite.projection

/-- Both same-colour sumsets contain every natural number from a common threshold. -/
def wishpool_target_prop : Prop :=
  ∀ (k : ℕ) (hk : 2 ≤ k), ∃ N : ℕ, ∀ n : ℕ, N ≤ n → ∀ c : Bool,
    ∃ a b : ℕ, a + b = n ∧
      ThueMorseLikeCofinite.colourAt hk a = some c ∧
      ThueMorseLikeCofinite.colourAt hk b = some c
