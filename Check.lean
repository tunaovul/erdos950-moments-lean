import Erdos950Moments

/-! Checks that `Erdos950Moments.proof` proves `Erdos950Moments.statement`, that the conclusion of
`Erdos950Moments.statement` is the statement of formal-conjectures'
`Erdos950.erdos_950.variants.debruijn_erdos_turan` (only its type is used: `type_of%`), and prints
the axioms the proof depends on. -/

theorem check : Erdos950Moments.statement := Erdos950Moments.proof

example : Erdos950Moments.statement ↔
    (Erdos950Moments.SaffariVaughan →
      type_of% Erdos950.erdos_950.variants.debruijn_erdos_turan) :=
  Iff.rfl

#print axioms check
