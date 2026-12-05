import LeanVerify.Invariants
namespace LeanVerify
theorem oliver_heaviside_ai_curve_price_nonzero (supply : Nat) :
    oliver_heaviside_aiCurvePrice supply > 0 := by
  unfold oliver_heaviside_aiCurvePrice oliver_heaviside_aiInitialPrice
  omega

theorem oliver_heaviside_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : oliver_heaviside_aiDisburse st caller amt = none := by
  simp [oliver_heaviside_aiDisburse, hAuth]

theorem oliver_heaviside_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : oliver_heaviside_aiDisburse st caller amt = none := by
  unfold oliver_heaviside_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
