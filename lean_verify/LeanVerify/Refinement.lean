import LeanVerify.Correctness
namespace LeanVerify
def ursus_immutable_ledgerInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (ursus_immutable_ledgerMint ursus_immutable_ledgerInit 2 (2 * ursus_immutable_ledgerUnitCostWei)).isSome = true := by decide
example : ursus_immutable_ledgerMint { ursus_immutable_ledgerInit with locked := 2 } 1 ursus_immutable_ledgerUnitCostWei = none := by decide
example : ursus_immutable_ledgerAcceptOwner ursus_immutable_ledgerInit 0 = none := by decide
end LeanVerify
