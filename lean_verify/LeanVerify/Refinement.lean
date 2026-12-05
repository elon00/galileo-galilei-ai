import LeanVerify.Correctness
namespace LeanVerify
def galileo_galilei_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (galileo_galilei_aiMint galileo_galilei_aiInit 2 (2 * galileo_galilei_aiUnitCostWei)).isSome = true := by decide
example : galileo_galilei_aiMint { galileo_galilei_aiInit with locked := 2 } 1 galileo_galilei_aiUnitCostWei = none := by decide
example : galileo_galilei_aiAcceptOwner galileo_galilei_aiInit 0 = none := by decide
end LeanVerify
