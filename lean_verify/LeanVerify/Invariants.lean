import LeanVerify.Transitions
namespace LeanVerify
def qmoosa_governance_protocolSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= qmoosa_governance_protocolMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
