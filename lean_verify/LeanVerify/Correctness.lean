import LeanVerify.Security
namespace LeanVerify
theorem taurus_momentum_amm_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : taurus_momentum_ammMint st amt val = some st') :
    st'.totalSupply <= taurus_momentum_ammMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold taurus_momentum_ammMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem taurus_momentum_amm_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : taurus_momentum_ammMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold taurus_momentum_ammMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
