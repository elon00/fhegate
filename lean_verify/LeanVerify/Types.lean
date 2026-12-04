-- Grounded in fhegate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def fhegateUnitCostWei : Nat := 100000
def fhegateMaxCap : Nat := 10000
def fhegateDecimals : Nat := 18
inductive FhegateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
