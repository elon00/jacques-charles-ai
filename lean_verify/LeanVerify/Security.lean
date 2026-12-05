import LeanVerify.Invariants
namespace LeanVerify
theorem jacques_charles_ai_curve_price_nonzero (supply : Nat) :
    jacques_charles_aiCurvePrice supply > 0 := by
  unfold jacques_charles_aiCurvePrice jacques_charles_aiInitialPrice
  omega

theorem jacques_charles_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : jacques_charles_aiDisburse st caller amt = none := by
  simp [jacques_charles_aiDisburse, hAuth]

theorem jacques_charles_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : jacques_charles_aiDisburse st caller amt = none := by
  unfold jacques_charles_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
