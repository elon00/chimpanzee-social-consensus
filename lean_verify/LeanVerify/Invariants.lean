import LeanVerify.Transitions
namespace LeanVerify
def chimpanzee_social_consensusSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= chimpanzee_social_consensusMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
