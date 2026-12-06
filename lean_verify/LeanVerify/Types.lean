-- Grounded in terra-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def terra_runUnitCostWei : Nat := 100000
def terra_runMaxCap : Nat := 10000
def terra_runDecimals : Nat := 18
inductive TerraRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
