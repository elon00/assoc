import LeanVerify.Transitions
namespace LeanVerify
def assocSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= assocMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
