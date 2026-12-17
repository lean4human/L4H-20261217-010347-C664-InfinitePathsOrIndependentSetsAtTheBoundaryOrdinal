import Mathlib

open Cardinal Ordinal SimpleGraph

def wishpool_target_prop : Prop :=
  let α : Ordinal.{0} := ω_ 1 ^ (ω + 2)
  ∀ G : SimpleGraph α.ToType,
    (∃ f : ℕ → α.ToType, Function.Injective f ∧ ∀ n, G.Adj (f n) (f (n + 1))) ∨
    (∃ s : Set α.ToType, G.IsIndepSet s ∧ typeLT s = α)
