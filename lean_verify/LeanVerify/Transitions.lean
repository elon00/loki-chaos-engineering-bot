import LeanVerify.State
namespace LeanVerify
def loki_chaos_engineering_botMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * loki_chaos_engineering_botUnitCostWei then none
  else if st.totalSupply + amount > loki_chaos_engineering_botMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def loki_chaos_engineering_botAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
