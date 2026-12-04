import LeanVerify.Correctness
namespace LeanVerify
def qain_project_qdInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (qain_project_qdMint qain_project_qdInit 2 (2 * qain_project_qdUnitCostWei)).isSome = true := by decide
example : qain_project_qdMint { qain_project_qdInit with locked := 2 } 1 qain_project_qdUnitCostWei = none := by decide
example : qain_project_qdAcceptOwner qain_project_qdInit 0 = none := by decide
end LeanVerify
