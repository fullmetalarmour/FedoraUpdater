module UpdateCore
    ( updateFedora
    , updateFlatpak
    , updateFirmware
    ) where

import System.Process (spawnProcess)
import Control.Monad (void)

updateFedora :: IO ()
updateFedora =
    terminal ["sudo", "dnf", "upgrade", "--refresh"]

updateFlatpak :: IO ()
updateFlatpak =
    terminal ["flatpak", "update"]

updateFirmware :: IO ()
updateFirmware =
    terminal ["fwupdmgr", "update"]

terminal :: [String] -> IO ()
terminal command =
    void (spawnProcess "alacritty" (["--hold", "-e"] ++ command))
