import LeanVerify.Invariants
namespace LeanVerify
theorem guardian_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : guardian_gateMint st amt val = none := by
  simp [guardian_gateMint, hLock]

theorem guardian_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * guardian_gateUnitCostWei) : guardian_gateMint st amt val = none := by
  unfold guardian_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem guardian_gate_zero_owner_rejected (st : ContractState) :
    guardian_gateAcceptOwner st 0 = none := by
  simp [guardian_gateAcceptOwner]
end LeanVerify
