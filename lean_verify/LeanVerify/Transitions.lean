import LeanVerify.State
namespace LeanVerify
def odin_runic_scriptingMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * odin_runic_scriptingUnitCostWei then none
  else if st.totalSupply + amount > odin_runic_scriptingMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def odin_runic_scriptingAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
