import LeanVerify.Correctness
namespace LeanVerify
def claimInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (claimMint claimInit 2 (2 * claimUnitCostWei)).isSome = true := by decide
example : claimMint { claimInit with locked := 2 } 1 claimUnitCostWei = none := by decide
example : claimAcceptOwner claimInit 0 = none := by decide
end LeanVerify
