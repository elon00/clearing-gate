import LeanVerify.Invariants
namespace LeanVerify
theorem clearing_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : clearing_gateMint st amt val = none := by
  simp [clearing_gateMint, hLock]

theorem clearing_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * clearing_gateUnitCostWei) : clearing_gateMint st amt val = none := by
  unfold clearing_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem clearing_gate_zero_owner_rejected (st : ContractState) :
    clearing_gateAcceptOwner st 0 = none := by
  simp [clearing_gateAcceptOwner]
end LeanVerify
