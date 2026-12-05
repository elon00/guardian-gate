import LeanVerify.Correctness
namespace LeanVerify
def guardian_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (guardian_gateMint guardian_gateInit 2 (2 * guardian_gateUnitCostWei)).isSome = true := by decide
example : guardian_gateMint { guardian_gateInit with locked := 2 } 1 guardian_gateUnitCostWei = none := by decide
example : guardian_gateAcceptOwner guardian_gateInit 0 = none := by decide
end LeanVerify
