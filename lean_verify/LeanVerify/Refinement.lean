import LeanVerify.Correctness
namespace LeanVerify
def nimbleInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (nimbleMint nimbleInit 2 (2 * nimbleUnitCostWei)).isSome = true := by decide
example : nimbleMint { nimbleInit with locked := 2 } 1 nimbleUnitCostWei = none := by decide
example : nimbleAcceptOwner nimbleInit 0 = none := by decide
end LeanVerify
