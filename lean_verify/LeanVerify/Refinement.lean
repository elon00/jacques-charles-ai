import LeanVerify.Correctness
namespace LeanVerify
def jacques_charles_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (jacques_charles_aiDisburse jacques_charles_aiInitReserve 7 200).isSome = true := by decide
example : jacques_charles_aiDisburse jacques_charles_aiInitReserve 9 200 = none := by decide
example : jacques_charles_aiDisburse jacques_charles_aiInitReserve 7 600 = none := by decide
end LeanVerify
