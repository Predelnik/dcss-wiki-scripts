#!/usr/bin/env bash

SCRIPT_DIR=$( cd -- "$( dirname -- "${BASH_SOURCE[0]}" )" &> /dev/null && pwd )
./wiki monsters > $SCRIPT_DIR/../yaml/monsters.yaml
./wiki spells > $SCRIPT_DIR/../yaml/spells.yaml
./wiki spellbooks > $SCRIPT_DIR/../yaml/spellbooks.yaml
./wiki monster_spells > $SCRIPT_DIR/../yaml/monster_spells.yaml
echo "YAML generation completed..."
