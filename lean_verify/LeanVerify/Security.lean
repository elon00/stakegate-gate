import LeanVerify.Invariants
namespace LeanVerify
theorem stakegate_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : stakegate_gateMint st amt val = none := by
  simp [stakegate_gateMint, hLock]

theorem stakegate_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * stakegate_gateUnitCostWei) : stakegate_gateMint st amt val = none := by
  unfold stakegate_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem stakegate_gate_zero_owner_rejected (st : ContractState) :
    stakegate_gateAcceptOwner st 0 = none := by
  simp [stakegate_gateAcceptOwner]
end LeanVerify
