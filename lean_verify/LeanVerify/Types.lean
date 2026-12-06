-- Grounded in taurus-momentum-amm (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def taurus_momentum_ammUnitCostWei : Nat := 100000
def taurus_momentum_ammMaxCap : Nat := 10000
def taurus_momentum_ammDecimals : Nat := 18
inductive TaurusMomentumAmmErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
