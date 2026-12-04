import LeanVerify.Correctness
namespace LeanVerify
def assocInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (assocMint assocInit 2 (2 * assocUnitCostWei)).isSome = true := by decide
example : assocMint { assocInit with locked := 2 } 1 assocUnitCostWei = none := by decide
example : assocAcceptOwner assocInit 0 = none := by decide
end LeanVerify
