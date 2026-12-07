import LeanVerify.Transitions
namespace LeanVerify
def odin_runic_scriptingSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= odin_runic_scriptingMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
