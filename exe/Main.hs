module Main (main) where

import Clash.Main
import System.Process

main :: IO ()
main = do
  defaultMain ["-fclash-hdldir","build","Echo","--verilog"]
  c"yosys -q -p \"synth_ice40 -top Echo -json build/Echo.json\" build/Echo.topEntity/Echo.v"
  c"nextpnr-ice40 --up5k --package sg48 --pcf Echo.pcf --asc build/Echo.asc --json build/Echo.json"
  c"icepack build/Echo.asc build/Echo.bin"
  c"iceprog build/Echo.bin"
  where c=callCommand
