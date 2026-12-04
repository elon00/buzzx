import LeanVerify.Correctness
namespace LeanVerify
def buzzxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (buzzxMint buzzxInit 2 (2 * buzzxUnitCostWei)).isSome = true := by decide
example : buzzxMint { buzzxInit with locked := 2 } 1 buzzxUnitCostWei = none := by decide
example : buzzxAcceptOwner buzzxInit 0 = none := by decide
end LeanVerify
