-- Grounded in kadem-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def kadem_gateUnitCostWei : Nat := 100000
def kadem_gateMaxCap : Nat := 10000
def kadem_gateDecimals : Nat := 18
inductive KademGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
