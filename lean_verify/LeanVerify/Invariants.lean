import LeanVerify.Transitions
namespace LeanVerify
def algobharat_agent_identity_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= algobharat_agent_identity_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
