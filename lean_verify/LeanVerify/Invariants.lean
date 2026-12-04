import LeanVerify.Transitions
namespace LeanVerify
def nimbleSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= nimbleMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
