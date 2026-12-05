import LeanVerify.Transitions
namespace LeanVerify
def curatorx_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= curatorx_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
