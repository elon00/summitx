-- Grounded in summitx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def summitxUnitCostWei : Nat := 1
def summitxMaxCap : Nat := 10000
def summitxDecimals : Nat := 9
inductive SummitxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
