import LeanVerify.Correctness
namespace LeanVerify
def odin_runic_scriptingInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (odin_runic_scriptingMint odin_runic_scriptingInit 2 (2 * odin_runic_scriptingUnitCostWei)).isSome = true := by decide
example : odin_runic_scriptingMint { odin_runic_scriptingInit with locked := 2 } 1 odin_runic_scriptingUnitCostWei = none := by decide
example : odin_runic_scriptingAcceptOwner odin_runic_scriptingInit 0 = none := by decide
end LeanVerify
