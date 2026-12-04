-- Grounded in Qain-Project-qd (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol, scripts/rea_inspector.py)
namespace LeanVerify
def qain_project_qdUnitCostWei : Nat := 100000
def qain_project_qdMaxCap : Nat := 10000
def qain_project_qdDecimals : Nat := 18
inductive QainProjectQdErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
