import LeanVerify.Correctness
namespace LeanVerify
def qmoosa_governance_protocolInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (qmoosa_governance_protocolMint qmoosa_governance_protocolInit 2 (2 * qmoosa_governance_protocolUnitCostWei)).isSome = true := by decide
example : qmoosa_governance_protocolMint { qmoosa_governance_protocolInit with locked := 2 } 1 qmoosa_governance_protocolUnitCostWei = none := by decide
example : qmoosa_governance_protocolAcceptOwner qmoosa_governance_protocolInit 0 = none := by decide
end LeanVerify
