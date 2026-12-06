-- Grounded in paygate-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def paygate_runUnitCostWei : Nat := 100000
def paygate_runMaxCap : Nat := 10000
def paygate_runDecimals : Nat := 18
inductive PaygateRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
