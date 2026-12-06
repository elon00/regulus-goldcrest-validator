-- Grounded in regulus-goldcrest-validator (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def regulus_goldcrest_validatorUnitCostWei : Nat := 100000
def regulus_goldcrest_validatorMaxCap : Nat := 10000
def regulus_goldcrest_validatorDecimals : Nat := 18
inductive RegulusGoldcrestValidatorErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
