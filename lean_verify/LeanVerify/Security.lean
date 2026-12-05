import LeanVerify.Invariants
namespace LeanVerify
theorem flamegas_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : flamegas_gateMint st amt val = none := by
  simp [flamegas_gateMint, hLock]

theorem flamegas_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * flamegas_gateUnitCostWei) : flamegas_gateMint st amt val = none := by
  unfold flamegas_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem flamegas_gate_zero_owner_rejected (st : ContractState) :
    flamegas_gateAcceptOwner st 0 = none := by
  simp [flamegas_gateAcceptOwner]
end LeanVerify
