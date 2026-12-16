module

/-
Copyright (c) 2026 Qatlib Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/

public import Mathlib.Basic.Complex.Basic
import Mathlib.Tactic.NormNum

/-!
# Controlled teleportation and the X-basis alphabet

Gao, Yan and Wang, arXiv:quant-ph/0403155v1, Eqs. (1)–(10).
The kets below are homogeneous coordinates. Stripping the common normalization
factor leaves the channel indicator of even parity and the Bell signs ±1.
The result for the two classical messages does not extend to arbitrary qubits.
-/

@[expose] public section

namespace QatlibQuantumCommunication.Papers.CtrlTeleport04.MainResults

noncomputable section

/-- Sign bit of a Bell bra or an X eigenstate. -/
def sign (minus : Bool) : ℂ := if minus then -1 else 1

/-- The four supported triples in the channel of Eq. (2). -/
def channel (a b c : Bool) : ℂ := if b == (a ^^ c) then 1 else 0

/-- Contract the message and Alice's register with the Bell bra labelled
by its parity and sign. The remaining coordinates are Bob's and Charlie's. -/
def branch (ψ : Bool → ℂ) (parity minus b c : Bool) : ℂ :=
  ψ false * channel parity b c + sign minus * ψ true * channel (!parity) b c

/-- Bob undoes the shift and then the sign, giving the four corrections I, X, Z, ZX. -/
def correct (shift minus : Bool) (v : Bool → ℂ) (b : Bool) : ℂ :=
  (if b then sign minus else 1) * v (b ^^ shift)

/-- All eight outcomes restore the original two amplitudes when Charlie cooperates. -/
theorem cooperative_recovery (ψ : Bool → ℂ) (parity minus c : Bool) :
    correct (parity ^^ c) minus (fun b => branch ψ parity minus b c) = ψ := by
  funext b
  cases parity <;> cases minus <;> cases c <;> cases b <;>
    simp [correct, branch, sign, channel]

/-- The two codewords in Eqs. (8) and (9), up to common normalization. -/
def message (negative b : Bool) : ℂ := if b then sign negative else 1

/-- Without conditioning on Charlie, the corrected joint state factors into
the message on Bob and a sign vector on Charlie, up to an overall sign. -/
theorem message_factorization (negative parity minus b c : Bool) :
    correct parity minus (fun j => branch (message negative) parity minus j c) b =
      message negative b * message (negative ^^ minus) c := by
  cases negative <;> cases parity <;> cases minus <;> cases b <;> cases c <;>
    simp [correct, branch, channel, sign, message]

/-- The wrong X-basis amplitude is identically zero before Charlie's register
is measured. The right amplitude is nonzero on each Charlie coordinate. -/
theorem direct_readout (negative parity minus c : Bool) :
    let v := correct parity minus (fun j => branch (message negative) parity minus j c)
    v false + sign (!negative) * v true = 0 ∧
    v false + sign negative * v true = 2 * message (negative ^^ minus) c ∧
    2 * message (negative ^^ minus) c ≠ 0 := by
  dsimp only
  simp only [message_factorization]
  cases negative <;> cases minus <;> cases c <;>
    norm_num [message, sign]

end

end QatlibQuantumCommunication.Papers.CtrlTeleport04.MainResults
