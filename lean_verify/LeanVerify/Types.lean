-- Grounded in quadratix-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def quadratix_runUnitCostWei : Nat := 100000
def quadratix_runMaxCap : Nat := 10000
def quadratix_runDecimals : Nat := 18
inductive QuadratixRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
