import LeanVerify.Invariants
namespace LeanVerify
theorem spatialx_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : spatialx_gateMint st amt val = none := by
  simp [spatialx_gateMint, hLock]

theorem spatialx_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * spatialx_gateUnitCostWei) : spatialx_gateMint st amt val = none := by
  unfold spatialx_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem spatialx_gate_zero_owner_rejected (st : ContractState) :
    spatialx_gateAcceptOwner st 0 = none := by
  simp [spatialx_gateAcceptOwner]
end LeanVerify
