import LeanVerify.Correctness
namespace LeanVerify
def lienx_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (lienx_lensMint lienx_lensInit 2 (2 * lienx_lensUnitCostWei)).isSome = true := by decide
example : lienx_lensMint { lienx_lensInit with locked := 2 } 1 lienx_lensUnitCostWei = none := by decide
example : lienx_lensAcceptOwner lienx_lensInit 0 = none := by decide
end LeanVerify
