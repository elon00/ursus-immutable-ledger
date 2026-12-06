import LeanVerify.Invariants
namespace LeanVerify
theorem ursus_immutable_ledger_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : ursus_immutable_ledgerMint st amt val = none := by
  simp [ursus_immutable_ledgerMint, hLock]

theorem ursus_immutable_ledger_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * ursus_immutable_ledgerUnitCostWei) : ursus_immutable_ledgerMint st amt val = none := by
  unfold ursus_immutable_ledgerMint
  simp [Nat.not_le_of_lt hUnder]

theorem ursus_immutable_ledger_zero_owner_rejected (st : ContractState) :
    ursus_immutable_ledgerAcceptOwner st 0 = none := by
  simp [ursus_immutable_ledgerAcceptOwner]
end LeanVerify
