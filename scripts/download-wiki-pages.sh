#!/usr/bin/env bash

SCRIPT_DIR=$( cd -- "$( dirname -- "${BASH_SOURCE[0]}" )" &> /dev/null && pwd )
curl --silent "https://crawl.chaosforge.org/index.php?title=module:Table_of_monsters&action=raw" -o $SCRIPT_DIR/../tables/Table_of_monsters.lua
curl --silent "https://crawl.chaosforge.org/index.php?title=module:Table_of_spells&action=raw" -o $SCRIPT_DIR/../tables/Table_of_spells.lua
curl --silent "https://crawl.chaosforge.org/index.php?title=module:Table_of_monster_spells&action=raw" -o $SCRIPT_DIR/../tables/Table_of_monster_spells.lua
curl --silent "https://crawl.chaosforge.org/index.php?title=module:Table_of_spellbooks&action=raw" -o $SCRIPT_DIR/../tables/Table_of_spellbooks.lua
echo "Wiki pages downloaded..."