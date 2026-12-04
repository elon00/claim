import LeanVerify.Transitions
namespace LeanVerify
def claimSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= claimMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
