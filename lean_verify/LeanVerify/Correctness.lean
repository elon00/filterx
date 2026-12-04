import LeanVerify.Security
namespace LeanVerify
theorem filterx_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : filterxMint st amt val = some st') :
    st'.totalSupply <= filterxMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold filterxMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem filterx_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : filterxMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold filterxMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
