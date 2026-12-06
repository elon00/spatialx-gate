import LeanVerify.Transitions
namespace LeanVerify
def spatialx_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= spatialx_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
