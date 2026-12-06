import LeanVerify.Correctness
namespace LeanVerify
def zkhom_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (zkhom_lensMint zkhom_lensInit 2 (2 * zkhom_lensUnitCostWei)).isSome = true := by decide
example : zkhom_lensMint { zkhom_lensInit with locked := 2 } 1 zkhom_lensUnitCostWei = none := by decide
example : zkhom_lensAcceptOwner zkhom_lensInit 0 = none := by decide
end LeanVerify
