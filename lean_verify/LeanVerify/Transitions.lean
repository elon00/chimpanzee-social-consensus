import LeanVerify.State
namespace LeanVerify
def chimpanzee_social_consensusMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * chimpanzee_social_consensusUnitCostWei then none
  else if st.totalSupply + amount > chimpanzee_social_consensusMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def chimpanzee_social_consensusAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
