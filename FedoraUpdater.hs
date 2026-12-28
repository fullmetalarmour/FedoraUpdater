{-# LANGUAGE OverloadedStrings #-}
{-# LANGUAGE OverloadedLabels #-}

module Main where

import qualified GI.Gtk as Gtk
import Data.GI.Base
import Control.Monad (void)
import UpdateCore

main :: IO ()
main = do
    Gtk.init

    app <- new Gtk.Application
        [ #applicationId := "org.daniel.fedoraupdater" ]

    on app #activate $ do
        window <- new Gtk.ApplicationWindow
            [ #application := app
            , #title := "Fedora Update Manager"
            , #defaultWidth := 400
            , #defaultHeight := 250
            ]

        layout <- new Gtk.Box
            [ #orientation := Gtk.OrientationVertical
            , #spacing := 15
            , #marginTop := 20
            , #marginBottom := 20
            , #marginStart := 20
            , #marginEnd := 20
            ]

        fedora <- new Gtk.Button
            [ #label := "Update Fedora" ]

        flatpak <- new Gtk.Button
            [ #label := "Update Flatpak" ]

        firmware <- new Gtk.Button
            [ #label := "Update Firmware" ]

        on fedora #clicked updateFedora
        on flatpak #clicked updateFlatpak
        on firmware #clicked updateFirmware

        #append layout fedora
        #append layout flatpak
        #append layout firmware

        #setChild window (Just layout)
        #present window

    void (#run app Nothing)
