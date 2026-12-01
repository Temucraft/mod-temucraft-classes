# AoE target caps (mod-temucraft-classes)

`Temucraft.Classes.AoECap` (default 20; 0 = no cap; -1 = stock caps) sets the cap of the player damage and melee
AoE attacks below at startup and on `.reload config` (src/TemucraftAoECap.cpp). Values are from the server
Spell.dbc in `_dev/server-dbc/dbc` (the client's patch-T copy). Death Knight spells are not touched.

## Capped player spells (no Death Knight)

Raised by AoECap:

| Spell | IDs | Stock cap | How |
|---|---|---|---|
| Whirlwind | 1680, 44949 (off-hand) | 4 | MaxAffectedTargets |
| Whirlwind (Bladestorm) | 50622 | 4 | MaxAffectedTargets |
| Divine Storm | 53385 (and the copy 53383) | 5 (tooltip says 4: `${$i-1}`) | MaxAffectedTargets |
| Cleave | 845, 7369, 11608, 11609, 20569, 25231, 47519, 47520 | 2 (target + 1) | chain targets, effect 0 |
| Hammer of the Righteous | 53595 | 3 | chain targets, effect 0 |
| Shadow Cleave (Metamorphosis) | 50581 | 3 | chain targets, effect 0 |

Glyphs that add targets (Glyph of Cleaving) still add theirs on top.

Left as they are:

| Spell | IDs | Cap | Why |
|---|---|---|---|
| Chain Lightning | 421 ... 49271 (8 ranks + Lightning Overload copies) | 3 | chain spell (talent proposal below) |
| Chain Heal | 1064, 10622, 10623, 25422, 25423, 55458, 55459 | 3 | smart heal (proposal below) |
| Multi-Shot | 2643 ... 49048 (8 ranks) | 3 | chain spell (proposal below) |
| Avenger's Shield | 31935, 32699, 32700, 48826, 48827 | 3 | bouncing spell (proposal below) |
| Seal of Command | 20424 (proc of 20375) | 3 (target + 2) | a proc on every swing: 20 would be too much |
| Intimidating Shout | 5246 | 5 | crowd control |
| Howl of Terror | 5484, 17928 | 5 | crowd control |
| Psychic Scream | 8122, 8124, 10888, 10890 | 2-5 by rank | crowd control |
| Mass Dispel | 32375, 32592 | 10 | not damage |
| Swipe (Cat) | 62078 | 1000 | no real cap |
| Swipe (Bear) | 779 ... 48562 | none | no cap |

Caps that live in core spell scripts, not in the data (AoECap can't change them; a module SpellScript bound in
`spell_script_names` could): Blade Flurry (1 extra target, spell_rog_blade_flurry), Starfall (each star hits 2,
spell_dru_starfall_dummy), Circle of Healing (5, 6 with glyph), Wild Growth (5, 6 with glyph), Divine Hymn and
Hymn of Hope (3).

## Tooltips that name the cap (client side, patch-T Spell.dbc)

The client fills these from its own Spell.dbc, so they show the stock number until patch-T gets the same field
values (MaxAffectedTargets or EffectChainTarget):

- Whirlwind 1680: "attack up to $i enemies" (field only)
- Bladestorm 46924: "Whirlwind up to $50622i nearby targets" (field of 50622 only)
- Divine Storm 53385: "up to ${$i-1} enemies" (field only; with 20 it reads 19, change to `$i` if wanted)
- Hammer of the Righteous 53595: "up to ${$x1-1} additional nearby targets" (field only)
- Shadow Cleave 50581: "affecting up to $x1 targets" (field only)
- Cleave (all ranks): "to the target and his $?s58366[two nearest allies][nearest ally]" (fixed words: needs new
  text, for example "to the target and up to ${$x1-1} nearby enemies")

## Proposal: extra targets for chain spells and smart heals (for Ryan to pick, not built)

Each line: an existing weak talent that could also give "+N targets/jumps" (SPELLMOD_JUMP_TARGETS, the modifier the
target glyphs use; for Prayer of Mending SPELLMOD_CHARGES), or a free talent spot (row/column, 0-based, from our
Talent.dbc) for a new node. A new node needs Talent.dbc + Spell.dbc rows in patch-T and the server copy.

| Spell | Existing talent to extend | Free spot for a new node |
|---|---|---|
| Chain Lightning (Elemental) | Storm, Earth and Fire (row 6 col 2, 3 ranks, already shortens Chain Lightning's cooldown): +1 target at rank 3 | Elemental row 6 col 0, or row 5 col 1 |
| Chain Heal (Restoration Shaman) | Improved Chain Heal (row 7 col 1, 2 ranks, +10/20% healing): +1 jump at rank 2 | Restoration row 5 col 0 / col 1 |
| Multi-Shot (Marksmanship) | Improved Barrage (row 6 col 2, 3 ranks): +1 target at rank 3 | Marksmanship row 5 col 1 / col 2 |
| Avenger's Shield (Protection Paladin) | Guarded by the Light (row 8 col 2, 2 ranks): +1 target per rank | Protection row 7 col 1, right above Avenger's Shield (row 8 col 1): "Improved Avenger's Shield" +1/+2 targets |
| Circle of Healing (Holy Priest) | Healing Prayers (row 4 col 0, 2 ranks, cheaper Prayer of Healing / Mending): +1 target per rank (needs a module script: the cap is in spell_pri_circle_of_healing) | Holy row 5 col 1 |
| Prayer of Mending (Priest) | Healing Prayers as above: +1 jump per rank (SPELLMOD_CHARGES on the aura) | same |
| Wild Growth (Restoration Druid) | Improved Tranquility (row 4 col 3, 2 ranks, weak): +1 target per rank (needs a module script: the cap is in spell_dru_wild_growth) | Restoration row 9 col 1, right above Wild Growth (row 10 col 1) |
| Blade Flurry (Combat Rogue), optional | Blade Twisting (row 5 col 2): +1 extra target per rank (module script) | Combat row 5 col 0 |

Other routes noted in the TODO: bigger target glyphs (Glyph of Chain Heal / Chain Lightning +2 instead of +1),
or leave the chain spells as they are.
