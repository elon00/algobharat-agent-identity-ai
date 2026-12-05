import LeanVerify.Correctness
namespace LeanVerify
def algobharat_agent_identity_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (algobharat_agent_identity_aiMint algobharat_agent_identity_aiInit 2 (2 * algobharat_agent_identity_aiUnitCostWei)).isSome = true := by decide
example : algobharat_agent_identity_aiMint { algobharat_agent_identity_aiInit with locked := 2 } 1 algobharat_agent_identity_aiUnitCostWei = none := by decide
example : algobharat_agent_identity_aiAcceptOwner algobharat_agent_identity_aiInit 0 = none := by decide
end LeanVerify
