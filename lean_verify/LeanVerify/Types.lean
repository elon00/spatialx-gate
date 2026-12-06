-- Grounded in spatialx-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def spatialx_gateUnitCostWei : Nat := 100000
def spatialx_gateMaxCap : Nat := 10000
def spatialx_gateDecimals : Nat := 18
inductive SpatialxGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
