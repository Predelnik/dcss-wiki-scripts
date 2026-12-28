#!/usr/bin/env bash

SCRIPT_DIR=$( cd -- "$( dirname -- "${BASH_SOURCE[0]}" )" &> /dev/null && pwd )
if [ -f ./util/wiki/wiki ]; then
   WIKI=./util/wiki/wiki
elif [ -f ./wiki]; then
   WIKI=./wiki
else
   echo ERROR:"./wiki script was not found"
fi
$WIKI monsters > $SCRIPT_DIR/../yaml/monsters.yaml
$WIKI spells > $SCRIPT_DIR/../yaml/spells.yaml
$WIKI spellbooks > $SCRIPT_DIR/../yaml/spellbooks.yaml
$WIKI monster_spells > $SCRIPT_DIR/../yaml/monster_spells.yaml
echo "YAML generation completed..."
