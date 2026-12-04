import LeanVerify.Transitions
namespace LeanVerify
def privySupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= privyMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
