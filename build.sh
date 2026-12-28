#!/usr/bin/env bash

set -e

cd "$(dirname "$0")"

ghc -dynamic -Wall FedoraUpdater.hs -o fedora-updater
