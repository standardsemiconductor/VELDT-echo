module Main (main) where

import Clash.Main

main :: IO ()
main = defaultMain ["-fclash-hdldir","build","Echo","--verilog"]
