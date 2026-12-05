import LeanVerify.Correctness
namespace LeanVerify
def oliver_heaviside_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (oliver_heaviside_aiDisburse oliver_heaviside_aiInitReserve 7 200).isSome = true := by decide
example : oliver_heaviside_aiDisburse oliver_heaviside_aiInitReserve 9 200 = none := by decide
example : oliver_heaviside_aiDisburse oliver_heaviside_aiInitReserve 7 600 = none := by decide
end LeanVerify
