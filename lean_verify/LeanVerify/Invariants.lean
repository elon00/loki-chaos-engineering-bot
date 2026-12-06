import LeanVerify.Transitions
namespace LeanVerify
def loki_chaos_engineering_botSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= loki_chaos_engineering_botMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
