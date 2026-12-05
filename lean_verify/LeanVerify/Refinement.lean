import LeanVerify.Correctness
namespace LeanVerify
def digitalidentity_aiInitNode : NodeGuardState := { paused := false, spent := 0, usedNonces := [] }
example : (digitalidentity_aiExecute digitalidentity_aiInitNode 101 5 true).isSome = true := by decide
example : digitalidentity_aiExecute digitalidentity_aiInitNode 101 5 false = none := by decide
example : digitalidentity_aiExecute { digitalidentity_aiInitNode with usedNonces := [101] } 101 5 true = none := by decide
end LeanVerify
