import LeanVerify.Transitions
namespace LeanVerify
def regulus_goldcrest_validatorSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= regulus_goldcrest_validatorMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
