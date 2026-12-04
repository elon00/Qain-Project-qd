import LeanVerify.Security
namespace LeanVerify
theorem qain_project_qd_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : qain_project_qdMint st amt val = some st') :
    st'.totalSupply <= qain_project_qdMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold qain_project_qdMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem qain_project_qd_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : qain_project_qdMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold qain_project_qdMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
