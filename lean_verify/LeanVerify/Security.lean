import LeanVerify.Invariants
namespace LeanVerify
theorem william_robert_grove_ai_curve_price_nonzero (supply : Nat) :
    william_robert_grove_aiCurvePrice supply > 0 := by
  unfold william_robert_grove_aiCurvePrice william_robert_grove_aiInitialPrice
  omega

theorem william_robert_grove_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : william_robert_grove_aiDisburse st caller amt = none := by
  simp [william_robert_grove_aiDisburse, hAuth]

theorem william_robert_grove_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : william_robert_grove_aiDisburse st caller amt = none := by
  unfold william_robert_grove_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
