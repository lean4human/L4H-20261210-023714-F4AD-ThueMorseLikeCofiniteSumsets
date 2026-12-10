-- trureturing-ref: 60e05b8f00446405fcf3d4251896a4c004852ef7
import Target
import D5.S1.Words.ThueMorseLikeCofiniteSumsets

open D5.S1.Words.ThueMorseLikeCofiniteSumsets (U)
open D5.S1.Words.ThueMorseLikeCofiniteSumsets.Source
  (seed projection iterate fixedPoint sourceColour cofinite_sumsets)

private theorem iterate_eq_cited {k : ℕ} (hk : 2 ≤ k) (j : ℕ)
    (a : ThueMorseLikeCofinite.Letter k) :
    ThueMorseLikeCofinite.iterate hk j a = iterate hk j a := by
  induction j with
  | zero => rfl
  | succ j ih =>
    simp only [ThueMorseLikeCofinite.iterate, iterate, ih] <;> rfl

private theorem colourAt_eq_cited {k : ℕ} (hk : 2 ≤ k) (i : ℕ) :
    ThueMorseLikeCofinite.colourAt hk i = some (sourceColour hk i) := by
  change ((ThueMorseLikeCofinite.iterate hk i (ThueMorseLikeCofinite.seed hk))[i]?).map
    projection = (some (fixedPoint hk i)).map projection
  have hseed : ThueMorseLikeCofinite.seed hk = seed hk := rfl
  rw [hseed, iterate_eq_cited]
  unfold fixedPoint
  generalize_proofs hi
  rw [List.getElem?_eq_getElem hi]

theorem wishpool_solution : wishpool_target_prop := by
  intro k hk
  refine ⟨U k (3 * k), ?_⟩
  intro n hn c
  obtain ⟨a, b, hab, ha, hb, _, _⟩ := cofinite_sumsets hk n hn c
  exact ⟨a, b, hab, by rw [colourAt_eq_cited, ha], by rw [colourAt_eq_cited, hb]⟩
