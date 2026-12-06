-- Grounded in qmoosa-governance-protocol (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, contracts/src/EmergencyGuardian.sol, contracts/src/QmoosaGovernor.sol)
namespace LeanVerify
def qmoosa_governance_protocolUnitCostWei : Nat := 100000
def qmoosa_governance_protocolMaxCap : Nat := 10000
def qmoosa_governance_protocolDecimals : Nat := 18
inductive QmoosaGovernanceProtocolErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
