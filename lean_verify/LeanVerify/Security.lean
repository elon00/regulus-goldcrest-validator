import LeanVerify.Invariants
namespace LeanVerify
theorem regulus_goldcrest_validator_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : regulus_goldcrest_validatorMint st amt val = none := by
  simp [regulus_goldcrest_validatorMint, hLock]

theorem regulus_goldcrest_validator_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * regulus_goldcrest_validatorUnitCostWei) : regulus_goldcrest_validatorMint st amt val = none := by
  unfold regulus_goldcrest_validatorMint
  simp [Nat.not_le_of_lt hUnder]

theorem regulus_goldcrest_validator_zero_owner_rejected (st : ContractState) :
    regulus_goldcrest_validatorAcceptOwner st 0 = none := by
  simp [regulus_goldcrest_validatorAcceptOwner]
end LeanVerify
