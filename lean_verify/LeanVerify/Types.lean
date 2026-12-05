-- Grounded in mirage-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def mirage_kitUnitCostWei : Nat := 100000
def mirage_kitMaxCap : Nat := 10000
def mirage_kitDecimals : Nat := 18
inductive MirageKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
