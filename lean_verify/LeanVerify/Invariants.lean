import LeanVerify.Transitions
namespace LeanVerify
def albert_sabin_aiCurvePrice (supply : Nat) : Nat :=
  albert_sabin_aiInitialPrice + albert_sabin_aiSlope * supply
end LeanVerify
