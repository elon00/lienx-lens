-- Grounded in lienx-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def lienx_lensUnitCostWei : Nat := 100000
def lienx_lensMaxCap : Nat := 10000
def lienx_lensDecimals : Nat := 18
inductive LienxLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
