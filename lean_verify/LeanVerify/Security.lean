import LeanVerify.Invariants
namespace LeanVerify
theorem qmoosa_governance_protocol_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : qmoosa_governance_protocolMint st amt val = none := by
  simp [qmoosa_governance_protocolMint, hLock]

theorem qmoosa_governance_protocol_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * qmoosa_governance_protocolUnitCostWei) : qmoosa_governance_protocolMint st amt val = none := by
  unfold qmoosa_governance_protocolMint
  simp [Nat.not_le_of_lt hUnder]

theorem qmoosa_governance_protocol_zero_owner_rejected (st : ContractState) :
    qmoosa_governance_protocolAcceptOwner st 0 = none := by
  simp [qmoosa_governance_protocolAcceptOwner]
end LeanVerify
