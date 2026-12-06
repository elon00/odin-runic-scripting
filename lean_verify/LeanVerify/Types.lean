-- Grounded in odin-runic-scripting (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def odin_runic_scriptingUnitCostWei : Nat := 100000
def odin_runic_scriptingMaxCap : Nat := 10000
def odin_runic_scriptingDecimals : Nat := 18
inductive OdinRunicScriptingErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
