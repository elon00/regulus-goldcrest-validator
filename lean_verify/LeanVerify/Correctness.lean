import LeanVerify.Security
namespace LeanVerify
theorem regulus_goldcrest_validator_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : regulus_goldcrest_validatorMint st amt val = some st') :
    st'.totalSupply <= regulus_goldcrest_validatorMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold regulus_goldcrest_validatorMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem regulus_goldcrest_validator_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : regulus_goldcrest_validatorMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold regulus_goldcrest_validatorMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
