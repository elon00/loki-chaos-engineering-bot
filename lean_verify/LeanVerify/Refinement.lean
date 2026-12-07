import LeanVerify.Correctness
namespace LeanVerify
def loki_chaos_engineering_botInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (loki_chaos_engineering_botMint loki_chaos_engineering_botInit 2 (2 * loki_chaos_engineering_botUnitCostWei)).isSome = true := by decide
example : loki_chaos_engineering_botMint { loki_chaos_engineering_botInit with locked := 2 } 1 loki_chaos_engineering_botUnitCostWei = none := by decide
example : loki_chaos_engineering_botAcceptOwner loki_chaos_engineering_botInit 0 = none := by decide
end LeanVerify
