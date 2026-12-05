import LeanVerify.Transitions
namespace LeanVerify
def enclavex_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= enclavex_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
