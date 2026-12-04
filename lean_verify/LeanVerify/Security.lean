import LeanVerify.Invariants
namespace LeanVerify
theorem filterx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : filterxMint st amt val = none := by
  simp [filterxMint, hLock]

theorem filterx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * filterxUnitCostWei) : filterxMint st amt val = none := by
  unfold filterxMint
  simp [Nat.not_le_of_lt hUnder]

theorem filterx_zero_owner_rejected (st : ContractState) :
    filterxAcceptOwner st 0 = none := by
  simp [filterxAcceptOwner]
end LeanVerify
