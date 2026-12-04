-- Grounded in buzzx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def buzzxUnitCostWei : Nat := 1
def buzzxMaxCap : Nat := 10000
def buzzxDecimals : Nat := 9
inductive BuzzxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
