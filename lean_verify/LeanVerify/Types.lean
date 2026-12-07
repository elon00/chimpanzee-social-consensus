-- Grounded in chimpanzee-social-consensus (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def chimpanzee_social_consensusUnitCostWei : Nat := 100000
def chimpanzee_social_consensusMaxCap : Nat := 10000
def chimpanzee_social_consensusDecimals : Nat := 18
inductive ChimpanzeeSocialConsensusErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
