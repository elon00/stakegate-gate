import LeanVerify.Correctness
namespace LeanVerify
def stakegate_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (stakegate_gateMint stakegate_gateInit 2 (2 * stakegate_gateUnitCostWei)).isSome = true := by decide
example : stakegate_gateMint { stakegate_gateInit with locked := 2 } 1 stakegate_gateUnitCostWei = none := by decide
example : stakegate_gateAcceptOwner stakegate_gateInit 0 = none := by decide
end LeanVerify
