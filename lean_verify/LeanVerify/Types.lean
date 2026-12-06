-- Grounded in aardvark-payload-sniffer (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def aardvark_payload_snifferUnitCostWei : Nat := 100000
def aardvark_payload_snifferMaxCap : Nat := 10000
def aardvark_payload_snifferDecimals : Nat := 18
inductive AardvarkPayloadSnifferErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
