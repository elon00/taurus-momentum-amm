import LeanVerify.Correctness
namespace LeanVerify
def taurus_momentum_ammInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (taurus_momentum_ammMint taurus_momentum_ammInit 2 (2 * taurus_momentum_ammUnitCostWei)).isSome = true := by decide
example : taurus_momentum_ammMint { taurus_momentum_ammInit with locked := 2 } 1 taurus_momentum_ammUnitCostWei = none := by decide
example : taurus_momentum_ammAcceptOwner taurus_momentum_ammInit 0 = none := by decide
end LeanVerify
