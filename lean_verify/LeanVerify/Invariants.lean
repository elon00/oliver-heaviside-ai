import LeanVerify.Transitions
namespace LeanVerify
def oliver_heaviside_aiCurvePrice (supply : Nat) : Nat :=
  oliver_heaviside_aiInitialPrice + oliver_heaviside_aiSlope * supply
end LeanVerify
