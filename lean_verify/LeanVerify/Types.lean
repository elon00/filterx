-- Grounded in filterx (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def filterxUnitCostWei : Nat := 100000
def filterxMaxCap : Nat := 10000
def filterxDecimals : Nat := 18
inductive FilterxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
