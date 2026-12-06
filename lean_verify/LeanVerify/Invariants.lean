import LeanVerify.Transitions
namespace LeanVerify
def taurus_momentum_ammSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= taurus_momentum_ammMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
