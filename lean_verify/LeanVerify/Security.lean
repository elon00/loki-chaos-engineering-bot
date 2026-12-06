import LeanVerify.Invariants
namespace LeanVerify
theorem loki_chaos_engineering_bot_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : loki_chaos_engineering_botMint st amt val = none := by
  simp [loki_chaos_engineering_botMint, hLock]

theorem loki_chaos_engineering_bot_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * loki_chaos_engineering_botUnitCostWei) : loki_chaos_engineering_botMint st amt val = none := by
  unfold loki_chaos_engineering_botMint
  simp [Nat.not_le_of_lt hUnder]

theorem loki_chaos_engineering_bot_zero_owner_rejected (st : ContractState) :
    loki_chaos_engineering_botAcceptOwner st 0 = none := by
  simp [loki_chaos_engineering_botAcceptOwner]
end LeanVerify
