# dcss-wiki-scripts

The scripts for updating Dungeon Crawl Stone Soup [wiki](http://crawl.chaosforge.org/) tables.
Currently updating of four tables is supported: [monsters](https://crawl.chaosforge.org/Module:Table_of_monsters), [spells](https://crawl.chaosforge.org/Module:Table_of_spells), [monster spells](https://crawl.chaosforge.org/Module:Table_of_monster_spells), [spellbooks](https://crawl.chaosforge.org/Module:Table_of_spellbooks).

Requires generation of game data in yaml format via `wiki` utility, currently existing in my fork of the game's repo. Links:
* [master version](https://github.com/Predelnik/crawl/tree/master-wiki)

To maintain the script it needs to be at least periodically rebased to an actual crawl [master branch](https://github.com/Predelnik/crawl/tree/master-wiki) and the compilation issues fixed. It has some maintenance burden because new flags etc. are added quite frequently.

All the changes are kept in a top commit for simplicity, mostly it's just a single file, similar to `monster` utility.
Currently master branch is main focus, but if need be, branch for stable version could as well be supported.

Requirements:
* Linux or WSL2 in case of windows preferrably.
* Essentials for building crawl itself https://github.com/crawl/crawl/blob/master/crawl-ref/INSTALL.md#ubuntu--debian
* Lua runtime, preferrably 5.4

1. Clone crawl repo from [my fork](https://github.com/Predelnik/crawl/tree/master-wiki), get onto `master-wiki` branch.
2. Clone [dcss-wiki-scripts](https://github.com/Predelnik/dcss-wiki-scripts) repo
3. Build wiki utility via `make wiki` in `crawl-ref/source` directory.
4. From `crawl-ref/source` run `scripts/full-update.sh` from dcss-wiki-scripts repo.
5. Update wiki tables from `dcss-wiki-scripts/tables/Table_of_..._new.lua` files. This currently needs to be done manually.
6. Detailed update logs are saved in that folder as well, which could be used for updating history section on wiki.
