{-# LANGUAGE DataKinds #-}
{-# LANGUAGE TemplateHaskell #-}
{-# LANGUAGE TypeOperators #-}

module Echo where

import Clash.Prelude
import Clash.Annotations.TH
import Hardware.UART
import Ice40.Clock (Lattice12Mhz,latticeRst)

echo :: HiddenClockResetEnable dom => Signal dom Bit -> Signal dom Bit
echo rx = txBit<$>o
  where
    o = uart 103$UARTI<$>rxWord`fmap`o<*>pure False<*>pure Nothing<*>rx<*>pure False<*>pure False

{-# NOINLINE topEntity #-}
topEntity
  :: "clk" ::: Clock Lattice12Mhz
  -> "rx"  ::: Signal Lattice12Mhz Bit
  -> "tx"  ::: Signal Lattice12Mhz Bit
topEntity clk rx = withClockResetEnable clk latticeRst enableGen $ echo rx
makeTopEntityWithName 'topEntity "Echo"
