import Mathlib

def wishpool_target_prop : Prop :=
  ¬ ∃ bases : Fin 4 → Fin 6 → Fin 6 → ℂ,
    (∀ (basis : Fin 4) (i j : Fin 6),
      Finset.univ.sum (fun coordinate : Fin 6 =>
        star (bases basis i coordinate) * bases basis j coordinate) =
          (if i = j then (1 : ℂ) else 0)) ∧
    (∀ (b c : Fin 4), b ≠ c → ∀ i j : Fin 6,
      Complex.normSq
        (Finset.univ.sum (fun coordinate : Fin 6 =>
          star (bases b i coordinate) * bases c j coordinate)) = (1 : ℝ) / 6)
