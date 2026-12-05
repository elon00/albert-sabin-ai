import LeanVerify.Invariants
namespace LeanVerify
theorem albert_sabin_ai_curve_price_nonzero (supply : Nat) :
    albert_sabin_aiCurvePrice supply > 0 := by
  unfold albert_sabin_aiCurvePrice albert_sabin_aiInitialPrice
  omega

theorem albert_sabin_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : albert_sabin_aiDisburse st caller amt = none := by
  simp [albert_sabin_aiDisburse, hAuth]

theorem albert_sabin_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : albert_sabin_aiDisburse st caller amt = none := by
  unfold albert_sabin_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
