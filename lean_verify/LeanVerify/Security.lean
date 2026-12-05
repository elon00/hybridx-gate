import LeanVerify.Invariants
namespace LeanVerify
theorem hybridx_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : hybridx_gateMint st amt val = none := by
  simp [hybridx_gateMint, hLock]

theorem hybridx_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * hybridx_gateUnitCostWei) : hybridx_gateMint st amt val = none := by
  unfold hybridx_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem hybridx_gate_zero_owner_rejected (st : ContractState) :
    hybridx_gateAcceptOwner st 0 = none := by
  simp [hybridx_gateAcceptOwner]
end LeanVerify
