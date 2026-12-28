#!/usr/bin/env bash

SCRIPT_DIR=$( cd -- "$( dirname -- "${BASH_SOURCE[0]}" )" &> /dev/null && pwd )
$SCRIPT_DIR/download-wiki-pages.sh
$SCRIPT_DIR/generate-yaml.sh
$SCRIPT_DIR/update-pages.sh