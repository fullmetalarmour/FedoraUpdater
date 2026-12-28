module UpdateCore
    ( updateFedora
    , updateFlatpak
    , updateFirmware
    ) where

import System.Process (spawnProcess)
import Control.Monad (void)

updateFedora :: Bool -> IO ()
updateFedora autoClose =
    terminal autoClose ["sudo", "dnf", "upgrade", "--refresh"]

updateFlatpak :: Bool -> IO ()
updateFlatpak autoClose =
    terminal autoClose ["flatpak", "update"]

updateFirmware :: Bool -> IO ()
updateFirmware autoClose =
    terminal autoClose ["fwupdmgr", "update"]

terminal :: Bool -> [String] -> IO ()
terminal autoClose command =
    void (spawnProcess "alacritty" (options ++ command))
    where
        options =
            if autoClose
                then ["-e"]
                else ["--hold", "-e"]
