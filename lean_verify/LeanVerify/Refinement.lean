import LeanVerify.Correctness
namespace LeanVerify
def regulus_goldcrest_validatorInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (regulus_goldcrest_validatorMint regulus_goldcrest_validatorInit 2 (2 * regulus_goldcrest_validatorUnitCostWei)).isSome = true := by decide
example : regulus_goldcrest_validatorMint { regulus_goldcrest_validatorInit with locked := 2 } 1 regulus_goldcrest_validatorUnitCostWei = none := by decide
example : regulus_goldcrest_validatorAcceptOwner regulus_goldcrest_validatorInit 0 = none := by decide
end LeanVerify
