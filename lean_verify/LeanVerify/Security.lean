import LeanVerify.Invariants
namespace LeanVerify
theorem kadem_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : kadem_gateMint st amt val = none := by
  simp [kadem_gateMint, hLock]

theorem kadem_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * kadem_gateUnitCostWei) : kadem_gateMint st amt val = none := by
  unfold kadem_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem kadem_gate_zero_owner_rejected (st : ContractState) :
    kadem_gateAcceptOwner st 0 = none := by
  simp [kadem_gateAcceptOwner]
end LeanVerify
