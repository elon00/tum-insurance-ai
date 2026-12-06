import LeanVerify.Transitions
namespace LeanVerify
def tum_insurance_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= tum_insurance_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
