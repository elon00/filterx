import LeanVerify.Correctness
namespace LeanVerify
def filterxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (filterxMint filterxInit 2 (2 * filterxUnitCostWei)).isSome = true := by decide
example : filterxMint { filterxInit with locked := 2 } 1 filterxUnitCostWei = none := by decide
example : filterxAcceptOwner filterxInit 0 = none := by decide
end LeanVerify
