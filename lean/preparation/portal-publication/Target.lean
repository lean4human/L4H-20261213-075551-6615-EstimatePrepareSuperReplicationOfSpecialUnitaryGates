import Mathlib

open scoped BigOperators ComplexOrder

abbrev GateMatrix (d : ℕ) := Matrix (Fin d) (Fin d) ℂ

abbrev ChoiIndex (d N : ℕ) := Fin N → Fin d × Fin d

abbrev TesterMatrix (d N : ℕ) := Matrix (ChoiIndex d N) (ChoiIndex d N) ℂ

def gateIsSpecialUnitary {d : ℕ} (U : GateMatrix d) : Prop :=
  U.conjTranspose * U = 1 ∧ U.det = 1

/-- An unnormalized channel Choi matrix has identity reference marginal. -/
def isGateChannelChoi {d : ℕ} (J : Matrix (Fin d × Fin d) (Fin d × Fin d) ℂ) :
    Prop :=
  J.PosSemidef ∧
    ∀ r r' : Fin d,
      ∑ o : Fin d, J (r, o) (r', o) = if r = r' then 1 else 0

/-- Unnormalized Choi matrix for conjugation by a unitary gate. -/
def unitaryGateChoi {d : ℕ} (U : GateMatrix d) :
    Matrix (Fin d × Fin d) (Fin d × Fin d) ℂ :=
  fun x y => U x.2 x.1 * star (U y.2 y.1)

/-- The input channel slots may be filled by independent channels. -/
def gateTesterInput {d N : ℕ}
    (J : Fin N → Matrix (Fin d × Fin d) (Fin d × Fin d) ℂ) :
    TesterMatrix d N :=
  fun x y => ∏ i : Fin N, J i (x i) (y i)

/-- The scalar-output Choi pairing from the process representation. -/
def gateTesterWeight {d N : ℕ} (W : TesterMatrix d N)
    (J : Fin N → Matrix (Fin d × Fin d) (Fin d × Fin d) ℂ) : ℂ :=
  Matrix.trace (W * (gateTesterInput J).transpose)

/-- Each outcome is completely positive and the total process is deterministic. -/
def isGateTester {d N L : ℕ} (W : Fin L → TesterMatrix d N) : Prop :=
  (∀ l : Fin L, (W l).PosSemidef) ∧
    ∀ J : Fin N → Matrix (Fin d × Fin d) (Fin d × Fin d) ℂ,
      (∀ i : Fin N, isGateChannelChoi (J i)) →
        ∑ l : Fin L, gateTesterWeight (W l) J = 1

/-- The squared Choi-state fidelity of a prepared gate and the true gate. -/
noncomputable def unitaryGateOverlap {d : ℕ} (U V : GateMatrix d) : ℝ :=
  Complex.normSq (Matrix.trace (U.conjTranspose * V)) / (d : ℝ) ^ 2

/-- The paper uses root fidelity. Its square is linear in the prepared
mixture because the ideal unitary channel has a pure Choi state. -/
noncomputable def estimatePrepareFidelity {d N L : ℕ} (M : ℕ)
    (W : Fin L → TesterMatrix d N) (estimate : Fin L → GateMatrix d)
    (U : GateMatrix d) : ℝ :=
  Real.sqrt (∑ l : Fin L,
    (gateTesterWeight (W l) (fun _ : Fin N => unitaryGateChoi U)).re *
      (unitaryGateOverlap U (estimate l)) ^ M)

/-- Existence of deterministic estimate-and-prepare protocols with fidelity
tending uniformly to one at every strictly superlinear subquadratic power. -/
def wishpool_target_prop : Prop :=
  ∀ d : ℕ, 2 ≤ d →
    ∀ δ : ℝ, 0 < δ → δ < 1 →
      ∀ ε : ℝ, 0 < ε →
        ∃ N₀ : ℕ, 1 ≤ N₀ ∧
          ∀ N : ℕ, N₀ ≤ N →
            ∃ (L : ℕ) (W : Fin L → TesterMatrix d N)
              (estimate : Fin L → GateMatrix d),
              isGateTester W ∧
              (∀ l : Fin L, gateIsSpecialUnitary (estimate l)) ∧
              ∀ U : GateMatrix d, gateIsSpecialUnitary U →
                1 - ε ≤ estimatePrepareFidelity
                  (Nat.floor (Real.rpow (N : ℝ) (2 - δ))) W estimate U
