import LeanVerify.Transitions
namespace LeanVerify
def qain_project_qdSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= qain_project_qdMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
