-- Grounded in galileo-galilei-ai (contracts/LaunchpadToken.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def galileo_galilei_aiUnitCostWei : Nat := 1
def galileo_galilei_aiMaxCap : Nat := 10000
def galileo_galilei_aiDecimals : Nat := 9
inductive GalileoGalileiAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
