import LeanVerify.Correctness
namespace LeanVerify
def chimpanzee_social_consensusInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (chimpanzee_social_consensusMint chimpanzee_social_consensusInit 2 (2 * chimpanzee_social_consensusUnitCostWei)).isSome = true := by decide
example : chimpanzee_social_consensusMint { chimpanzee_social_consensusInit with locked := 2 } 1 chimpanzee_social_consensusUnitCostWei = none := by decide
example : chimpanzee_social_consensusAcceptOwner chimpanzee_social_consensusInit 0 = none := by decide
end LeanVerify
