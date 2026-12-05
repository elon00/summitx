import LeanVerify.Correctness
namespace LeanVerify
def summitxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (summitxMint summitxInit 2 (2 * summitxUnitCostWei)).isSome = true := by decide
example : summitxMint { summitxInit with locked := 2 } 1 summitxUnitCostWei = none := by decide
example : summitxAcceptOwner summitxInit 0 = none := by decide
end LeanVerify
