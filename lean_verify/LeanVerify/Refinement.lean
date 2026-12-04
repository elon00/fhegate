import LeanVerify.Correctness
namespace LeanVerify
def fhegateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (fhegateMint fhegateInit 2 (2 * fhegateUnitCostWei)).isSome = true := by decide
example : fhegateMint { fhegateInit with locked := 2 } 1 fhegateUnitCostWei = none := by decide
example : fhegateAcceptOwner fhegateInit 0 = none := by decide
end LeanVerify
