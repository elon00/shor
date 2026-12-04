import LeanVerify.Transitions
namespace LeanVerify
def shorSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= shorMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
