import LeanVerify.Transitions
namespace LeanVerify
def jacques_charles_aiCurvePrice (supply : Nat) : Nat :=
  jacques_charles_aiInitialPrice + jacques_charles_aiSlope * supply
end LeanVerify
