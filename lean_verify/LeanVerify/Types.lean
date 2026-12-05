-- Grounded in clearing-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def clearing_gateUnitCostWei : Nat := 100000
def clearing_gateMaxCap : Nat := 10000
def clearing_gateDecimals : Nat := 18
inductive ClearingGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
