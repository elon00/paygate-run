import LeanVerify.Correctness
namespace LeanVerify
def paygate_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (paygate_runMint paygate_runInit 2 (2 * paygate_runUnitCostWei)).isSome = true := by decide
example : paygate_runMint { paygate_runInit with locked := 2 } 1 paygate_runUnitCostWei = none := by decide
example : paygate_runAcceptOwner paygate_runInit 0 = none := by decide
end LeanVerify
