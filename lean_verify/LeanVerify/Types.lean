-- Grounded in enclavex-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def enclavex_runUnitCostWei : Nat := 100000
def enclavex_runMaxCap : Nat := 10000
def enclavex_runDecimals : Nat := 18
inductive EnclavexRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
