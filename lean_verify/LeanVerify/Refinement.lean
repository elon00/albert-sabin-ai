import LeanVerify.Correctness
namespace LeanVerify
def albert_sabin_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (albert_sabin_aiDisburse albert_sabin_aiInitReserve 7 200).isSome = true := by decide
example : albert_sabin_aiDisburse albert_sabin_aiInitReserve 9 200 = none := by decide
example : albert_sabin_aiDisburse albert_sabin_aiInitReserve 7 600 = none := by decide
end LeanVerify
