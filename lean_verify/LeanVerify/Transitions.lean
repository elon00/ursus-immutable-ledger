import LeanVerify.State
namespace LeanVerify
def ursus_immutable_ledgerMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * ursus_immutable_ledgerUnitCostWei then none
  else if st.totalSupply + amount > ursus_immutable_ledgerMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def ursus_immutable_ledgerAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
