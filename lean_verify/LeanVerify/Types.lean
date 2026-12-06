-- Grounded in loki-chaos-engineering-bot (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def loki_chaos_engineering_botUnitCostWei : Nat := 100000
def loki_chaos_engineering_botMaxCap : Nat := 10000
def loki_chaos_engineering_botDecimals : Nat := 18
inductive LokiChaosEngineeringBotErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
