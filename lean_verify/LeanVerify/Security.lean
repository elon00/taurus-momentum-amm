import LeanVerify.Invariants
namespace LeanVerify
theorem taurus_momentum_amm_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : taurus_momentum_ammMint st amt val = none := by
  simp [taurus_momentum_ammMint, hLock]

theorem taurus_momentum_amm_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * taurus_momentum_ammUnitCostWei) : taurus_momentum_ammMint st amt val = none := by
  unfold taurus_momentum_ammMint
  simp [Nat.not_le_of_lt hUnder]

theorem taurus_momentum_amm_zero_owner_rejected (st : ContractState) :
    taurus_momentum_ammAcceptOwner st 0 = none := by
  simp [taurus_momentum_ammAcceptOwner]
end LeanVerify
