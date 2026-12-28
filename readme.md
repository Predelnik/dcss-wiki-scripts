# dcss-wiki-scripts

The scripts for updating Dungeon Crawl Stone Soup wiki tables.
Currently supports updating of four tables: monsters, spells, monster spells, spellbooks.

Requires generation of game data in yaml format via `wiki` utility, currently existing in my fork of the game's repo. Links:
[Link](https://github.com/Predelnik/crawl/tree/master-wiki)
All the changes are kept in a top commit for simplicity, mostly it's just a single file, similar to `monster` utility.
Currently master branch is main focus, but if need be, branch for stable version could as well be supported.

Requirements:
* Linux or WSL2 in case of windows preferrably.
* Essentials for building crawl itself https://github.com/crawl/crawl/blob/master/crawl-ref/INSTALL.md#ubuntu--debian
* Lua runtime, preferrably 5.4

1. Clone crawl repo from my fork, get onto `master-wiki` branch.
2. Clone dcss-wiki-scripts repo
3. Build wiki utility via `make wiki` in `crawl-ref/source` directory.
4. From `crawl-ref/source` call `scripts/full-update.sh` from dcss-wiki-scripts repo.
5. Update wiki tables from `dcss-wiki-scripts/tables/Table_of_...` lua files. This currently needs to be done manually.
