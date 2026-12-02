# mod-temucraft-classes

Class changes: new talents and their scripts, new racials, and reagents as a player's choice.

- **Talent points from level 2** (`Temucraft.Talents.FirstLevel`), one more each level, times `Rate.Talent` (1.5 on Temucraft).
- **57 new talents** across all classes (Talent.dbc 2286-2342, spells 95100-95271), placed in free spots of the stock trees. Scripted ones include Bloom, Templar's Bulwark, Lone Wolf, Focused Fire, Predatory Discipline, Lingering Rage, Demonic Energies, Demonic Brand, Bane of Havoc, Unsealed Wrath, Light's Vigil, Arcane Wrath and Spearing Strike.
- **New racials** (learned with the racial skill): Ruthless, Big Game Hunter, Artisan's Precision, Shatter Curse, Rapid Regeneration, Elune's Light, Eureka!, Touch of the Grave.
- **Racial bonuses at their best** (`Temucraft.Racials.BestBonuses`): every passive racial bonus at the strongest it ever was, versions combined (Cultivation +15 Herbalism and +25 Deftness), 29 racials the 3.3.5 client never had (Might of the Mountain, Touch of Elune, Plainsrunning, Jack of All Trades...). Table and details: [docs/racials.md](docs/racials.md).
- **Starting pets:** new warlocks know Summon Imp and new hunters have their pet (dismissed), with Summon Imp or Call Pet on the action bar; the pet is not out at the start (`Temucraft.ClassChanges.StartingPetReady`). Older hunters and warlocks get theirs once on their next login (see below).
- **Reagents as a choice:** 120 class spells have their reagents back; each player picks with `.temucraft reagents on|off` (server default in the config).
- **Early spells** (rank A): class spells come earlier, the level 60 ones by level 20, and spells only class quests taught are also sold at the class trainer (see below).

## Install

1. Put this folder in `modules/` of your AzerothCore source, re-run CMake and build.
2. The SQL in `data/sql/` is applied by the worldserver on its next start (AzerothCore's module updater). Every file deletes its own rows before inserting them, so running one again is safe.
   Copy `conf/mod-temucraft-classes.conf.dist` to your `configs/modules/` as `mod-temucraft-classes.conf` to change its settings.
3. **Client.** `client/patch-C.MPQ/` is a patch folder, not a packed MPQ: pack it yourself (for example with Ladik's MPQ Editor: new MPQ, add the folder contents keeping the `DBFilesClient\` path) and put the `.MPQ` in the game's `Data/` folder. Each DBC in it is the stock 3.3.5a (12340) file plus only this module's rows.
   **Using more than one Temucraft module, or other DBC changes?** Two patches that both carry `Spell.dbc` overwrite each other (the later letter wins). Use the all-in-one patch from the Temucraft configuration repo (`client/patch-5.MPQ/`, every Temucraft change merged), or merge the rows yourself. The server side never conflicts: it reads this module's rows from the `*_dbc` tables in `data/sql/`.

## What it adds, and where

| Database | Table | IDs |
|---|---|---|
| world | `spell_dbc` | 95041-95048, 95100-95271 (new), plus 120 stock class spells with reagents back |
| world | `talent_dbc` | 2286-2342 |
| world | `spell_dbc` | 95800-95834 (best racial bonuses: `mod_temucraft_racial_bonuses.sql`) |
| world | `skilllineability_dbc` | 31798, 31800-31806 (racials), 31950-32049 (best racial bonuses) |
| world | `spell_linked_spell` | 95817 (Jack of All Trades' helpers 95818-95821) |
| world | `spell_ranks`, `spell_proc`, `spell_script_names` | for the spells above (Swift Judgement 95259 uses the stock `spell_pal_judgement_of_light`: it judges the seal; its 1 min cooldown is its own) |
| world | `creature_template` (+`_model`) | 601990 (Summon Hawk) |
| characters | `mod_temucraft_character_setting` (setting `reagents`) | per character |
| world | `trainer_spell` | class trainer levels (early spells); added rows carry `VerifiedBuild` -1811 (class tweaks) or -1812 (early spells) |
| world | `quest_template` | `MinLevel` / `QuestLevel` of class quests that teach a spell (early spells) |
| world | `mod_temucraft_early_spell_quest` | spell -> quests that teach it (early spells) |
| characters | `mod_temucraft_classes_pet_grant` | one row per hunter or warlock already given its starting pet |
| client | `Spell.dbc`, `Talent.dbc`, `SkillLineAbility.dbc` | the same rows |

## Works with other modules

- Overrides 120 stock class spells (only their reagents change): another module changing the same spells clashes.
- Talents take free tree spots of the stock trees: another talent mod using the same spots or Talent IDs 2286-2342 clashes.
- Talent scripts hook stock spells: Rejuvenation, Regrowth, Ferocious Bite, Holy Shock, Life Tap.

## Independence

This module doesn't need any other module, nor any other Temucraft module. The starting pet grant reads hunters' pets from
`player_starting_pet` (modpak F-128 of mod-worgoblin-high-elf) and uses a stock beast without it.

## Customising IDs

The entries above are a block reserved for this module. Spell and talent IDs are fixed: they are in the scripts and the client DBCs.

## Texts and translations

The 7 player-facing texts (chat messages, gossip options) are in the `module_string` table under the module name
`mod-temucraft-classes`, so they can be changed without rebuilding. Translations go in `module_string_locale` with the same
module and id plus the locale (`deDE`, `esES`, `frFR`, ...). If a row is missing the English text in the code is used.

Part of the Temucraft modules for AzerothCore 3.3.5a.

## Starting pets for older characters

New warlocks know Summon Imp and new hunters get their race's pet (modpak F-128 in mod-worgoblin-high-elf). With
`Temucraft.ClassChanges.StartingPetReady` (default 1) the pet is not out at the start: a moment after the first login the
hunter's pet is dismissed (as with Dismiss Pet, so Call Pet brings it out) and Summon Imp or Call Pet goes in the first
free slot of the main action bar. At 0 the Imp is summoned and the hunter's pet stays out, as before. `src/TemucraftStartingPetGrant.cpp` gives the same
to characters made before that, once, on login (`Temucraft.ClassChanges.StartingPetGrant.Enable`, default 1):

- A warlock that doesn't know Summon Imp learns it.
- A hunter with no pet at all (no current pet and no row in `character_pet`, stable included) gets the pet a new hunter
  of its race gets, made the same way as F-128 does, plus Call Pet, Dismiss Pet, Revive Pet and Feed Pet. The pet is the
  race's row in `player_starting_pet`, else its kin race's, else its home race's (as F-128), else Human's, else a stock
  wolf or boar. Any level counts, as new hunters get theirs at level 1. Nothing happens while `Worgoblin.StartingPet.Enable`
  is 0 (new hunters get no pet then either).
- Every handled character gets a row in `mod_temucraft_classes_pet_grant`, also when it already had a pet, so it never
  runs twice. New characters are only marked. Bots are skipped and not marked. A hunter that is dead or on a flight
  path gets it on a later login.
- Delete a character's row to give it again.

## Early spells

Rank A of the early spells proposal (`_tools/early-spells-2026-11-26` in the Temucraft project), approved 2026-11-26,
for the 9 classes (never Death Knight). `data/sql/db-world/base/mod_temucraft_early_spells.sql` is built by
`tools/build_early_spells.py` from that proposal; change the tool or the proposal and run it again rather than editing it.

- **Rule.** The level a spell is first learned: 1-9 halved (rounded up), 10 -> 5, 11-30 -> 11-15, 31-60 -> 16-20, above
  60 kept. Later ranks: the same rule up to level 20; above 20 they come as many levels earlier as rank 1 moved, at most
  10, never before the rank below them. A spell never comes before a spell it needs (trainer `ReqAbility`,
  `spell_required`): Greater Blessing of Might and Wisdom therefore stay with the Blessing rank they need (50 and 52,
  then each rank with its Blessing rank), and Nature's Grasp ranks 3-8 with their Entangling Roots rank.
- **Trainers.** 1,665 class trainer rows change level (343 first ranks, 1,322 ranks). Each row only changes while it is
  still at its stock level, so the file is safe to run again and later hand edits stay. Other files of this module
  follow the same rule: Parachute and Totemic Recall 5, Heroic Leap 17, Redirect 18, Rune of Power 19, Call of the Pack
  17; Power Word: Barrier 20, Stonewall Slam 13, Overloaded Blast ranks 16-70, Elune's Arrow ranks 13-71 (C++ and conf).
- **Quest spells.** Class quests that teach a spell, and the class quests before them in their chain, start at the new
  level (206 quests). The spells only those quests taught are also sold at the main class trainer from the new level
  (16 spells, rows with `VerifiedBuild` -1812; the starting area lists get the level 5 ones too): Defensive Stance, Taunt, Sunder Armor (5), Berserker Stance (15),
  Redemption (11), Tame Beast (5), Polymorph: Pig (20), Summon Voidwalker (5), Summon Succubus (13), Summon Felhunter
  (15), Inferno (19), Ritual of Doom (20), Bear Form, Growl, Maul (5) and Cure Poison (12). Not sold: Summon Imp and the
  hunter pet spells (given at the start), the first totems (their quests also give the totem item they need; only the
  quest levels move), and the spells the trainer already teaches (class mounts, Intercept, Sense Undead, Aquatic Form,
  Conjure Water, Charger, Dreadsteed).
- **Quest skip** (`src/TemucraftEarlySpells.cpp`, `Temucraft.Classes.EarlySpells`, default 1). When a player learns one
  of those spells another way (trainer, a bot's level up, a GM) and has none of its quests in the log or done, the
  quests of their class and race that teach it are marked done without rewards, with the quests before them in the
  chain, so later quests still unlock. Doing the quest gives nothing extra. The list is `mod_temucraft_early_spell_quest`.
- **Class mounts** follow the rule: Summon Warhorse and Summon Felsteed at 13 (their learn spells also teach Apprentice
  Riding), Charger, Summon Charger and Dreadsteed at 17 at the trainer, their level 60 quests at 20. Those three epic
  class mounts no longer need Journeyman Riding (33391): the trainer `ReqAbility` and the `spell_required` rows are
  dropped. The core casts a known mount without checking Riding and the client does not check it either; their speed
  is the spell's own. Other mounts keep their requirements.
- **Starting area trainers.** The small class trainer lists of the starting areas (trainers 2, 6, 8, 10, 12, 15, 17, 32,
  34) also teach the spells that moved from level 7-10 to 5 or lower (6 to 10 per class, Totemic Recall and the level 5
  quest spells included), copied from the main list with its price and level (`VerifiedBuild` -1812).
  mod-temucraft-auto-learn reads every Type 0 trainer, so it sees them too (one entry per spell).
- **Bots** get the same levels with `Playerbots.TemucraftEarlySpells` in our mod-playerbots fork; otherwise they learn
  from the trainer lists like players.
- **Off / revert.** With `Temucraft.Classes.EarlySpells = 0` the SQL still applies (levels and trainer rows); only the
  quest skip is off. A full revert needs the stock trainer levels: run
  `data/sql/optional/mod_temucraft_early_spells_revert.sql` by hand and remove `mod_temucraft_early_spells.sql` before
  the next start (it is applied again when the server sees it changed).

## Requirements (forges, anvils, tools, soul shards)

The client's spell data lost some stock requirements. The server puts them back per kind, as
`Temucraft.Requirements.Anvil / Forge / CookingFire / OtherFocus / Tools / SoulShards` says (1 = required, the
default; 0 = not required). The stock values are in `mod_temucraft_requirement` (1,427 rows); they apply at startup
and on `.reload config`.

## Deleted characters

When a character is deleted for good (`OnPlayerDeleteFromDB`, in the same transaction as the core's own deletes; not a `CharDelete.Method = 1` unlink, which can be restored), these go with it:

- its `mod_temucraft_classes_pet_grant` row (the starting pet mark, `src/TemucraftStartingPetGrant.cpp`),
- its `mod_temucraft_racial_camp` row (racial camp spot, `src/racials/TemucraftRacialActives.cpp`),
- its `reagents` row in `mod_temucraft_character_setting` (reagent choice, `src/TemucraftReagents.cpp`).

`data/sql/db-characters/base/mod_temucraft_classes_character_cleanup.sql` removes the same rows of characters deleted
before; it is safe to run again.

## Shared headers

`TemucraftPlayerSettings.h`, `TemucraftModuleText.h`, `TemucraftAddonMessage.h`, `TemucraftSettingsRegistry.h` and `TemucraftLocked.h` in `src/` and its subfolders are shared with other Temucraft modules and must stay the same everywhere (all modules
share one include path). `_tools\check_shared_headers.py` checks the copies (`--fix` copies the canonical one over
them). This module holds the canonical `TemucraftLocked.h`; the canonical `TemucraftPlayerSettings.h` is in mod-temucraft-player-settings, `TemucraftModuleText.h` is in mod-temucraft, `TemucraftAddonMessage.h` is in mod-temucraft-client-version, `TemucraftSettingsRegistry.h` is in mod-temucraft-player-settings. Change the canonical copy, then run the check with `--fix`.

## Temucraft Settings window

The reagents choice (`.temucraft reagents on|off`) is also a switch in the client's Temucraft Settings window
(Gameplay > Class spells use reagents, id `reagents`), registered in `TemucraftReagents.cpp` through
`TemucraftSettingsRegistry.h`. Same checks as the command: `Temucraft.Reagents.Enable` (hidden when off),
`Temucraft.Reagents.AllowChoice` (locked when 0), RBAC 102050. Its label and tooltip are texts 8 and 9 in
`module_string`. Without mod-temucraft-player-settings nothing reads it.

## Also in this module

These were separate modules; they now live here, each with its own folder under `src/`, its own config file in
`conf/` (same file and key names as before) and its notes under `docs/`. Their SQL files kept their names, so nothing
is applied twice. Remove the old module folders from `modules/` before building.

| Was | What | Code | Notes |
|---|---|---|---|
| mod-temucraft-class-tweaks | class and race changes, reworks and new class spells | `src/class_tweaks` | [docs/class_tweaks.md](docs/class_tweaks.md) |
| mod-temucraft-new-spells | new spells (Power Word: Barrier and others) | `src/new_spells` | [docs/new_spells.md](docs/new_spells.md) |
| mod-temucraft-racials | racial changes and heritage (racial bonuses) | `src/racials` | [docs/racials.md](docs/racials.md) |
| mod-temucraft-pushback | spell pushback: off, Wrath or classic | `src/pushback` | [docs/pushback.md](docs/pushback.md) |
| mod-temucraft-ranged-autoattack | right-click Auto Shot for every class | `src/ranged_autoattack` | [docs/ranged_autoattack.md](docs/ranged_autoattack.md) |
