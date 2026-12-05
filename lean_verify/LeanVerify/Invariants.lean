import LeanVerify.Transitions
namespace LeanVerify
def lienx_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= lienx_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
