import LeanVerify.Invariants
namespace LeanVerify
theorem chimpanzee_social_consensus_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : chimpanzee_social_consensusMint st amt val = none := by
  simp [chimpanzee_social_consensusMint, hLock]

theorem chimpanzee_social_consensus_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * chimpanzee_social_consensusUnitCostWei) : chimpanzee_social_consensusMint st amt val = none := by
  unfold chimpanzee_social_consensusMint
  simp [Nat.not_le_of_lt hUnder]

theorem chimpanzee_social_consensus_zero_owner_rejected (st : ContractState) :
    chimpanzee_social_consensusAcceptOwner st 0 = none := by
  simp [chimpanzee_social_consensusAcceptOwner]
end LeanVerify
