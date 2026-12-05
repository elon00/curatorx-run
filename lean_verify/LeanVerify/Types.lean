-- Grounded in curatorx-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def curatorx_runUnitCostWei : Nat := 100000
def curatorx_runMaxCap : Nat := 10000
def curatorx_runDecimals : Nat := 18
inductive CuratorxRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
