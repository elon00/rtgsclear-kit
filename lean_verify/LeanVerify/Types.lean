-- Grounded in rtgsclear-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def rtgsclear_kitUnitCostWei : Nat := 100000
def rtgsclear_kitMaxCap : Nat := 10000
def rtgsclear_kitDecimals : Nat := 18
inductive RtgsclearKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
