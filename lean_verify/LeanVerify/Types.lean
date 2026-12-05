-- Grounded in algobharat-agent-identity-ai (contracts/ABIDProtocol.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def algobharat_agent_identity_aiUnitCostWei : Nat := 100000
def algobharat_agent_identity_aiMaxCap : Nat := 10000
def algobharat_agent_identity_aiDecimals : Nat := 9
inductive AlgobharatAgentIdentityAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
