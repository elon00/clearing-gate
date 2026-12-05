import LeanVerify.Correctness
namespace LeanVerify
def clearing_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (clearing_gateMint clearing_gateInit 2 (2 * clearing_gateUnitCostWei)).isSome = true := by decide
example : clearing_gateMint { clearing_gateInit with locked := 2 } 1 clearing_gateUnitCostWei = none := by decide
example : clearing_gateAcceptOwner clearing_gateInit 0 = none := by decide
end LeanVerify
