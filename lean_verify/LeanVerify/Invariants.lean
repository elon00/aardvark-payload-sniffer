import LeanVerify.Transitions
namespace LeanVerify
def aardvark_payload_snifferSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= aardvark_payload_snifferMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
