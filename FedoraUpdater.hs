
{-# LANGUAGE OverloadedStrings #-}
{-# LANGUAGE OverloadedLabels #-}

module Main where

import qualified GI.Gtk as Gtk
import qualified GI.Gio as Gio
import qualified Data.Text as T
import Data.GI.Base
import Control.Monad (void)
import UpdateCore

main :: IO ()
main = do
    Gtk.init

    app <- new Gtk.Application
        [ #applicationId := "org.daniel.fedoraupdater" ]

    _ <- on app #activate $ do

        -- Main application window
        window <- new Gtk.ApplicationWindow
            [ #application := app
            , #title := "FedoraUpdater"
            , #defaultWidth := 600
            , #defaultHeight := 400
            ]

        -- Root layout
        root <- new Gtk.Box
            [ #orientation := Gtk.OrientationVertical
            , #spacing := 0
            ]

        -- Main content area
        content <- new Gtk.Box
            [ #orientation := Gtk.OrientationVertical
            , #spacing := 10
            , #marginTop := 20
            , #marginBottom := 20
            , #marginStart := 20
            , #marginEnd := 20
            , #vexpand := True
            ]

        -- Section heading
        heading <- new Gtk.Label
            [ #label := "Software updates"
            , #xalign := 0
            ]

        #addCssClass heading "title-2"

        -- Update buttons
        fedora <- new Gtk.Button
            [ #label := "Update Fedora" ]

        flatpak <- new Gtk.Button
            [ #label := "Update Flatpak" ]

        firmware <- new Gtk.Button
            [ #label := "Update Firmware" ]

        autoClose <- new Gtk.CheckButton
            [ #label := "Automatically close terminal when finished"
            , #active := False
            ]

        -- Update operations
        _ <- on fedora #clicked $ do
            close <- #getActive autoClose
            updateFedora close

        _ <- on flatpak #clicked $ do
            close <- #getActive autoClose
            updateFlatpak close

        _ <- on firmware #clicked $ do
            close <- #getActive autoClose
            updateFirmware close

        -- Register menu actions
        addAction app "quit" $
            #quit app

        addAction app "update-fedora" $ do
            close <- #getActive autoClose
            updateFedora close

        addAction app "update-flatpak" $ do
            close <- #getActive autoClose
            updateFlatpak close

        addAction app "update-firmware" $ do
            close <- #getActive autoClose
            updateFirmware close

        addAction app "toggle-auto-close" $ do
            active <- #getActive autoClose
            #setActive autoClose (not active)

        addAction app "about" $ do
            dialog <- new Gtk.AboutDialog
                [ #programName := "FedoraUpdater"
                , #version := "0.3.0-dev"
                , #comments := "Graphical update manager for Fedora Linux"
                , #website := "https://gitlab.com/fullmetalarmour/fedoraupdater"
                , #transientFor := window
                , #modal := True
                ]

            #present dialog

        -- Traditional menu bar
        menuModel <- Gio.menuNew

        fileMenu <- Gio.menuNew
        #append fileMenu (Just "Quit") (Just "app.quit")

        updatesMenu <- Gio.menuNew
        #append updatesMenu (Just "Update Fedora") (Just "app.update-fedora")
        #append updatesMenu (Just "Update Flatpak") (Just "app.update-flatpak")
        #append updatesMenu (Just "Update Firmware") (Just "app.update-firmware")

        settingsMenu <- Gio.menuNew
        #append settingsMenu
            (Just "Toggle automatic terminal closing")
            (Just "app.toggle-auto-close")

        helpMenu <- Gio.menuNew
        #append helpMenu
            (Just "About FedoraUpdater")
            (Just "app.about")

        #appendSubmenu menuModel (Just "File") fileMenu
        #appendSubmenu menuModel (Just "Updates") updatesMenu
        #appendSubmenu menuModel (Just "Settings") settingsMenu
        #appendSubmenu menuModel (Just "Help") helpMenu

        menuBar <- Gtk.popoverMenuBarNewFromModel (Just menuModel)

        -- Populate content area
        #append content heading
        #append content fedora
        #append content flatpak
        #append content firmware
        #append content autoClose

        -- Status bar separator
        separator <- new Gtk.Separator
            [ #orientation := Gtk.OrientationHorizontal ]

        -- Status bar
        statusBar <- new Gtk.Box
            [ #orientation := Gtk.OrientationHorizontal
            , #spacing := 10
            , #marginTop := 6
            , #marginBottom := 6
            , #marginStart := 10
            , #marginEnd := 10
            ]

        status <- new Gtk.Label
            [ #label := "Ready"
            , #xalign := 0
            , #hexpand := True
            ]

        version <- new Gtk.Label
            [ #label := "FedoraUpdater 0.3.0-dev" ]

        #append statusBar status
        #append statusBar version

        -- Assemble main window
        #append root menuBar
        #append root content
        #append root separator
        #append root statusBar

        #setChild window (Just root)
        #present window

    void (#run app Nothing)

addAction :: Gtk.Application -> String -> IO () -> IO ()
addAction app name handler = do
    action <- Gio.simpleActionNew (T.pack name) Nothing

    _ <- on action #activate $ \_ ->
        handler

    #addAction app action
