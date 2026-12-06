-- Grounded in ursus-immutable-ledger (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def ursus_immutable_ledgerUnitCostWei : Nat := 100000
def ursus_immutable_ledgerMaxCap : Nat := 10000
def ursus_immutable_ledgerDecimals : Nat := 18
inductive UrsusImmutableLedgerErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
