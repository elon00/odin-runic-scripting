import LeanVerify.Invariants
namespace LeanVerify
theorem odin_runic_scripting_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : odin_runic_scriptingMint st amt val = none := by
  simp [odin_runic_scriptingMint, hLock]

theorem odin_runic_scripting_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * odin_runic_scriptingUnitCostWei) : odin_runic_scriptingMint st amt val = none := by
  unfold odin_runic_scriptingMint
  simp [Nat.not_le_of_lt hUnder]

theorem odin_runic_scripting_zero_owner_rejected (st : ContractState) :
    odin_runic_scriptingAcceptOwner st 0 = none := by
  simp [odin_runic_scriptingAcceptOwner]
end LeanVerify
