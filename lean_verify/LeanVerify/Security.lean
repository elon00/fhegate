import LeanVerify.Invariants
namespace LeanVerify
theorem fhegate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : fhegateMint st amt val = none := by
  simp [fhegateMint, hLock]

theorem fhegate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * fhegateUnitCostWei) : fhegateMint st amt val = none := by
  unfold fhegateMint
  simp [Nat.not_le_of_lt hUnder]

theorem fhegate_zero_owner_rejected (st : ContractState) :
    fhegateAcceptOwner st 0 = none := by
  simp [fhegateAcceptOwner]
end LeanVerify
