module Main (main) where

import Clash.Main
import Control.Monad
import System.Environment
import System.Process

main :: IO ()
main = getArgs >>= \args -> do
  defaultMain ["-fclash-hdldir","build","Echo","--verilog"]
  c"yosys -q -p \"synth_ice40 -top Echo -json build/Echo.json\" build/Echo.topEntity/Echo.v"
  c"nextpnr-ice40 --up5k --package sg48 --pcf Echo.pcf --asc build/Echo.asc --json build/Echo.json"
  c"icepack build/Echo.asc build/Echo.bin"
  when (args==["prog"])$c"iceprog build/Echo.bin"
  where c=callCommand
