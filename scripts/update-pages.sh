#!/usr/bin/env bash

SCRIPT_DIR=$( cd -- "$( dirname -- "${BASH_SOURCE[0]}" )" &> /dev/null && pwd )
(
  cd $SCRIPT_DIR/../update-from-yaml
  lua update-from-yaml.lua --spec ../specs/mon-spec.yaml --current ../tables/Table_of_monsters.lua ../yaml/monsters.yaml -o ../tables/Table_of_monsters_new.lua > ../tables/Table_of_monsters.log
  lua update-from-yaml.lua --spec ../specs/spell-spec.yaml --current ../tables/Table_of_spells.lua ../yaml/spells.yaml -o ../tables/Table_of_spells_new.lua > ../tables/Table_of_spells.log
  lua update-from-yaml.lua --spec ../specs/spell-spec.yaml --current ../tables/Table_of_monster_spells.lua ../yaml/monster_spells.yaml -o ../tables/Table_of_monster_spells_new.lua > ../tables/Table_of_monster_spells.log
  lua update-from-yaml.lua --spec ../specs/spellbook-spec.yaml --current ../tables/Table_of_spellbooks.lua ../yaml/spellbooks.yaml -o ../tables/Table_of_spellbooks_new.lua > ../tables/Table_of_spellbooks.log
)
echo "Pages updated with new data..."
echo "See results in '`realpath "$SCRIPT_DIR/../tables"`' directory."