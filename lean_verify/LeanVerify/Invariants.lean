import LeanVerify.Transitions
namespace LeanVerify
def quadratix_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= quadratix_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
