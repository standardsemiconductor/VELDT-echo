module Main (main) where

import Control.Concurrent.Async
import Sport.Serial
import System.IO
import System.Posix.Terminal

main :: IO ()
main = withSerial defSerialCfg{path="/dev/ttyUSB0",speed=B19200}$ \s-> do
  hSetBuffering stdin NoBuffering
  hSetBuffering stdout NoBuffering
  hSetBuffering s NoBuffering
  hSetEcho stdin True
  concurrently_ (getChar >>= hPutChar s) (hGetChar s >>= putChar)
