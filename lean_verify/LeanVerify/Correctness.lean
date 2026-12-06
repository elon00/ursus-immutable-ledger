import LeanVerify.Security
namespace LeanVerify
theorem ursus_immutable_ledger_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : ursus_immutable_ledgerMint st amt val = some st') :
    st'.totalSupply <= ursus_immutable_ledgerMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold ursus_immutable_ledgerMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem ursus_immutable_ledger_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : ursus_immutable_ledgerMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold ursus_immutable_ledgerMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
