import LeanVerify.Invariants
namespace LeanVerify
theorem qain_project_qd_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : qain_project_qdMint st amt val = none := by
  simp [qain_project_qdMint, hLock]

theorem qain_project_qd_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * qain_project_qdUnitCostWei) : qain_project_qdMint st amt val = none := by
  unfold qain_project_qdMint
  simp [Nat.not_le_of_lt hUnder]

theorem qain_project_qd_zero_owner_rejected (st : ContractState) :
    qain_project_qdAcceptOwner st 0 = none := by
  simp [qain_project_qdAcceptOwner]
end LeanVerify
