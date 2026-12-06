-- Grounded in zkhom-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def zkhom_lensUnitCostWei : Nat := 100000
def zkhom_lensMaxCap : Nat := 10000
def zkhom_lensDecimals : Nat := 18
inductive ZkhomLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
