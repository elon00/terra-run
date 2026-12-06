import LeanVerify.Correctness
namespace LeanVerify
def terra_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (terra_runMint terra_runInit 2 (2 * terra_runUnitCostWei)).isSome = true := by decide
example : terra_runMint { terra_runInit with locked := 2 } 1 terra_runUnitCostWei = none := by decide
example : terra_runAcceptOwner terra_runInit 0 = none := by decide
end LeanVerify
