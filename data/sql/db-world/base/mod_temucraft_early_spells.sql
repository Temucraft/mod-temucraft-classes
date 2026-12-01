-- mod-temucraft-classes: early spells (rank A, approved 2026-11-26). Re-runnable. Built by tools/build_early_spells.py
-- from _tools/early-spells-2026-11-26 (do not edit by hand: change the tool or the proposal and run it again).
-- First ranks: levels 1-9 halved (round up), 10 -> 5, 11-30 -> 11-15, 31-60 -> 16-20, above 60 kept. Ranks: the same
-- below 21; above 20 earlier by as much as rank 1 moved (at most 10 levels), never before the rank below it or a spell
-- they need. Every change only touches a row still at its stock level, so hand edits made later stay.
-- The revert file is data/sql/optional/mod_temucraft_early_spells_revert.sql.

-- 1) Class trainer levels (Type 0 trainers of the class).
DROP TEMPORARY TABLE IF EXISTS `tmp_temucraft_early_spells`;
CREATE TEMPORARY TABLE `tmp_temucraft_early_spells` (`Class` tinyint unsigned NOT NULL, `SpellId` int unsigned NOT NULL,
  `StockLevel` tinyint unsigned NOT NULL, `NewLevel` tinyint unsigned NOT NULL, PRIMARY KEY (`Class`, `SpellId`));
INSERT INTO `tmp_temucraft_early_spells` (`Class`, `SpellId`, `StockLevel`, `NewLevel`) VALUES
(1, 100, 4, 2), -- Warrior Charge 1
(1, 772, 4, 2), -- Warrior Rend 1
(1, 3127, 6, 3), -- Warrior Parry
(1, 6343, 6, 3), -- Warrior Thunder Clap 1
(1, 34428, 6, 3), -- Warrior Victory Rush
(1, 284, 8, 4), -- Warrior Heroic Strike 2
(1, 1715, 8, 4), -- Warrior Hamstring
(1, 2687, 10, 5), -- Warrior Bloodrage
(1, 6546, 10, 5), -- Warrior Rend 2
(1, 72, 12, 11), -- Warrior Shield Bash
(1, 5242, 12, 11), -- Warrior Battle Shout 2
(1, 7384, 12, 11), -- Warrior Overpower
(1, 285, 16, 12), -- Warrior Heroic Strike 3
(1, 676, 18, 12), -- Warrior Disarm
(1, 694, 16, 12), -- Warrior Mocking Blow
(1, 1160, 14, 12), -- Warrior Demoralizing Shout 1
(1, 2565, 16, 12), -- Warrior Shield Block
(1, 6572, 14, 12), -- Warrior Revenge 1
(1, 8198, 18, 12), -- Warrior Thunder Clap 2
(1, 674, 20, 13), -- Warrior Dual Wield
(1, 845, 20, 13), -- Warrior Cleave 1
(1, 5246, 22, 13), -- Warrior Intimidating Shout
(1, 6547, 20, 13), -- Warrior Rend 3
(1, 12678, 20, 13), -- Warrior Stance Mastery
(1, 20230, 20, 13), -- Warrior Retaliation
(1, 1161, 26, 14), -- Warrior Challenging Shout
(1, 5308, 24, 14), -- Warrior Execute 1
(1, 871, 28, 15), -- Warrior Shield Wall
(1, 1464, 30, 15), -- Warrior Slam 1
(1, 20252, 30, 15), -- Warrior Intercept
(1, 18499, 32, 16), -- Warrior Berserker Rage
(1, 750, 40, 17), -- Warrior Plate Mail
(1, 1680, 36, 17), -- Warrior Whirlwind
(1, 6552, 38, 17), -- Warrior Pummel
(1, 23922, 40, 17), -- Warrior Shield Slam 1
(1, 1719, 50, 19), -- Warrior Recklessness
(1, 6190, 24, 22), -- Warrior Demoralizing Shout 2
(1, 6574, 24, 22), -- Warrior Revenge 2
(1, 20658, 32, 22), -- Warrior Execute 2
(1, 7369, 30, 23), -- Warrior Cleave 2
(1, 6178, 26, 24), -- Warrior Charge 2
(1, 8204, 28, 25), -- Warrior Thunder Clap 3
(1, 6548, 30, 28), -- Warrior Rend 4
(1, 8820, 38, 28), -- Warrior Slam 2
(1, 20660, 40, 30), -- Warrior Execute 3
(1, 7379, 34, 32), -- Warrior Revenge 3
(1, 11554, 34, 32), -- Warrior Demoralizing Shout 3
(1, 11608, 40, 33), -- Warrior Cleave 3
(1, 8205, 38, 35), -- Warrior Thunder Clap 4
(1, 11604, 46, 36), -- Warrior Slam 3
(1, 11572, 40, 38), -- Warrior Rend 5
(1, 20661, 48, 38), -- Warrior Execute 4
(1, 21551, 48, 38), -- Warrior Mortal Strike 2
(1, 23923, 48, 38), -- Warrior Shield Slam 2
(1, 11555, 44, 42), -- Warrior Demoralizing Shout 4
(1, 11600, 44, 42), -- Warrior Revenge 4
(1, 11609, 50, 43), -- Warrior Cleave 4
(1, 11578, 46, 44), -- Warrior Charge 3
(1, 11605, 54, 44), -- Warrior Slam 4
(1, 21552, 54, 44), -- Warrior Mortal Strike 3
(1, 23924, 54, 44), -- Warrior Shield Slam 3
(1, 11580, 48, 45), -- Warrior Thunder Clap 5
(1, 20662, 56, 46), -- Warrior Execute 5
(1, 11573, 50, 48), -- Warrior Rend 6
(1, 21553, 60, 50), -- Warrior Mortal Strike 4
(1, 23925, 60, 50), -- Warrior Shield Slam 4
(1, 30016, 60, 50), -- Warrior Devastate 2
(1, 25241, 61, 51), -- Warrior Slam 5
(1, 11556, 54, 52), -- Warrior Demoralizing Shout 5
(1, 11601, 54, 52), -- Warrior Revenge 5
(1, 20569, 60, 53), -- Warrior Cleave 5
(1, 11581, 58, 55), -- Warrior Thunder Clap 6
(1, 25234, 65, 55), -- Warrior Execute 6
(1, 25248, 66, 56), -- Warrior Mortal Strike 5
(1, 25258, 66, 56), -- Warrior Shield Slam 5
(1, 11574, 60, 58), -- Warrior Rend 7
(1, 25288, 60, 58), -- Warrior Revenge 6
(1, 25242, 69, 59), -- Warrior Slam 6
(1, 25202, 62, 60), -- Warrior Demoralizing Shout 6
(1, 25236, 70, 60), -- Warrior Execute 7
(1, 30022, 70, 60), -- Warrior Devastate 3
(1, 30330, 70, 60), -- Warrior Mortal Strike 6
(1, 30356, 70, 60), -- Warrior Shield Slam 6
(1, 25231, 68, 61), -- Warrior Cleave 6
(1, 25269, 63, 61), -- Warrior Revenge 7
(1, 47470, 73, 63), -- Warrior Execute 8
(1, 25264, 67, 64), -- Warrior Thunder Clap 7
(1, 47474, 74, 64), -- Warrior Slam 7
(1, 47485, 75, 65), -- Warrior Mortal Strike 7
(1, 47487, 75, 65), -- Warrior Shield Slam 7
(1, 47497, 75, 65), -- Warrior Devastate 4
(1, 47519, 72, 65), -- Warrior Cleave 7
(1, 25208, 68, 66), -- Warrior Rend 8
(1, 25203, 70, 68), -- Warrior Demoralizing Shout 7
(1, 30357, 70, 68), -- Warrior Revenge 8
(1, 46845, 71, 69), -- Warrior Rend 9
(1, 47475, 79, 69), -- Warrior Slam 8
(1, 47471, 80, 70), -- Warrior Execute 9
(1, 47486, 80, 70), -- Warrior Mortal Strike 8
(1, 47488, 80, 70), -- Warrior Shield Slam 8
(1, 47498, 80, 70), -- Warrior Devastate 5
(1, 47501, 73, 70), -- Warrior Thunder Clap 8
(1, 47520, 77, 70), -- Warrior Cleave 8
(1, 47465, 76, 74), -- Warrior Rend 10
(1, 47502, 78, 75), -- Warrior Thunder Clap 9
(1, 47437, 79, 77), -- Warrior Demoralizing Shout 8
(1, 57823, 80, 78), -- Warrior Revenge 9
(2, 10321, 4, 2), -- Paladin Judgement
(2, 19740, 4, 2), -- Paladin Blessing of Might 1
(2, 498, 6, 3), -- Paladin Divine Protection
(2, 639, 6, 3), -- Paladin Holy Light 2
(2, 853, 8, 4), -- Paladin Hammer of Justice 1
(2, 1152, 8, 4), -- Paladin Purify
(2, 3127, 8, 4), -- Paladin Parry
(2, 633, 10, 5), -- Paladin Lay on Hands 1
(2, 1022, 10, 5), -- Paladin Hand of Protection 1
(2, 10290, 10, 5), -- Paladin Devotion Aura 2
(2, 19834, 12, 11), -- Paladin Blessing of Might 2
(2, 53408, 12, 11), -- Paladin Judgement of Wisdom
(2, 647, 14, 12), -- Paladin Holy Light 3
(2, 1044, 18, 12), -- Paladin Hand of Freedom
(2, 7294, 16, 12), -- Paladin Retribution Aura 1
(2, 19742, 14, 12), -- Paladin Blessing of Wisdom 1
(2, 25780, 16, 12), -- Paladin Righteous Fury
(2, 31789, 14, 12), -- Paladin Righteous Defense
(2, 62124, 16, 12), -- Paladin Hand of Reckoning
(2, 643, 20, 13), -- Paladin Devotion Aura 3
(2, 879, 20, 13), -- Paladin Exorcism 1
(2, 5502, 20, 13), -- Paladin Sense Undead
(2, 13820, 20, 13), -- Paladin Summon Warhorse
(2, 19746, 22, 13), -- Paladin Concentration Aura
(2, 19750, 20, 13), -- Paladin Flash of Light 1
(2, 20164, 22, 13), -- Paladin Seal of Justice
(2, 20217, 20, 13), -- Paladin Blessing of Kings
(2, 26573, 20, 13), -- Paladin Consecration 1
(2, 34768, 20, 13), -- Paladin Summon Warhorse
(2, 1038, 26, 14), -- Paladin Hand of Salvation
(2, 10326, 24, 14), -- Paladin Turn Evil
(2, 19752, 30, 15), -- Paladin Divine Intervention
(2, 19876, 28, 15), -- Paladin Shadow Resistance Aura 1
(2, 20165, 30, 15), -- Paladin Seal of Light
(2, 53407, 28, 15), -- Paladin Judgement of Justice
(2, 642, 34, 16), -- Paladin Divine Shield
(2, 19888, 32, 16), -- Paladin Frost Resistance Aura 1
(2, 750, 40, 17), -- Paladin Plate Mail
(2, 19891, 36, 17), -- Paladin Fire Resistance Aura 1
(2, 20166, 38, 17), -- Paladin Seal of Wisdom
(2, 23214, 40, 17), -- Paladin Charger
(2, 34767, 40, 17), -- Paladin Summon Charger
(2, 4987, 42, 18), -- Paladin Cleanse
(2, 6940, 46, 18), -- Paladin Hand of Sacrifice
(2, 24275, 44, 18), -- Paladin Hammer of Wrath 1
(2, 2812, 50, 19), -- Paladin Holy Wrath 1
(2, 5599, 24, 19), -- Paladin Hand of Protection 2
(2, 19939, 26, 19), -- Paladin Flash of Light 2
(2, 5588, 24, 20), -- Paladin Hammer of Justice 2
(2, 19835, 22, 20), -- Paladin Blessing of Might 3
(2, 25898, 60, 20), -- Paladin Greater Blessing of Kings
(2, 25899, 60, 20), -- Paladin Greater Blessing of Sanctuary
(2, 5614, 28, 21), -- Paladin Exorcism 2
(2, 10298, 26, 22), -- Paladin Retribution Aura 2
(2, 19850, 24, 22), -- Paladin Blessing of Wisdom 2
(2, 10322, 24, 23), -- Paladin Redemption 2
(2, 20116, 30, 23), -- Paladin Consecration 2
(2, 2800, 30, 25), -- Paladin Lay on Hands 2
(2, 19940, 34, 27), -- Paladin Flash of Light 3
(2, 5615, 36, 29), -- Paladin Exorcism 3
(2, 19836, 32, 30), -- Paladin Blessing of Might 4
(2, 19895, 40, 30), -- Paladin Shadow Resistance Aura 2
(2, 10299, 36, 32), -- Paladin Retribution Aura 3
(2, 19852, 34, 32), -- Paladin Blessing of Wisdom 3
(2, 10278, 38, 33), -- Paladin Hand of Protection 3
(2, 20922, 40, 33), -- Paladin Consecration 3
(2, 19897, 44, 34), -- Paladin Frost Resistance Aura 2
(2, 10324, 36, 35), -- Paladin Redemption 3
(2, 19941, 42, 35), -- Paladin Flash of Light 4
(2, 5589, 40, 36), -- Paladin Hammer of Justice 3
(2, 10312, 44, 37), -- Paladin Exorcism 4
(2, 19899, 48, 38), -- Paladin Fire Resistance Aura 2
(2, 20929, 48, 38), -- Paladin Holy Shock 2
(2, 19837, 42, 40), -- Paladin Blessing of Might 5
(2, 20927, 50, 40), -- Paladin Holy Shield 2
(2, 10300, 46, 42), -- Paladin Retribution Aura 4
(2, 19853, 44, 42), -- Paladin Blessing of Wisdom 4
(2, 19896, 52, 42), -- Paladin Shadow Resistance Aura 3
(2, 24274, 52, 42), -- Paladin Hammer of Wrath 2
(2, 19942, 50, 43), -- Paladin Flash of Light 5
(2, 20923, 50, 43), -- Paladin Consecration 4
(2, 10310, 50, 45), -- Paladin Lay on Hands 3
(2, 10313, 52, 45), -- Paladin Exorcism 5
(2, 19898, 56, 46), -- Paladin Frost Resistance Aura 3
(2, 20930, 56, 46), -- Paladin Holy Shock 3
(2, 20772, 48, 47), -- Paladin Redemption 4
(2, 10308, 54, 50), -- Paladin Hammer of Justice 4
(2, 10318, 60, 50), -- Paladin Holy Wrath 2
(2, 19838, 52, 50), -- Paladin Blessing of Might 6
(2, 19900, 60, 50), -- Paladin Fire Resistance Aura 3
(2, 20928, 60, 50), -- Paladin Holy Shield 3
(2, 24239, 60, 50), -- Paladin Hammer of Wrath 3
(2, 25782, 52, 50), -- Paladin Greater Blessing of Might 1
(2, 32699, 60, 50), -- Paladin Avenger's Shield 2
(2, 19943, 58, 51), -- Paladin Flash of Light 6
(2, 10301, 56, 52), -- Paladin Retribution Aura 5
(2, 19854, 54, 52), -- Paladin Blessing of Wisdom 5
(2, 25894, 54, 52), -- Paladin Greater Blessing of Wisdom 1
(2, 10314, 60, 53), -- Paladin Exorcism 6
(2, 20924, 60, 53), -- Paladin Consecration 5
(2, 27151, 63, 53), -- Paladin Shadow Resistance Aura 4
(2, 27174, 64, 54), -- Paladin Holy Shock 4
(2, 25290, 60, 58), -- Paladin Blessing of Wisdom 6
(2, 25291, 60, 58), -- Paladin Blessing of Might 7
(2, 25916, 60, 58), -- Paladin Greater Blessing of Might 2
(2, 25918, 60, 58), -- Paladin Greater Blessing of Wisdom 2
(2, 27152, 68, 58), -- Paladin Frost Resistance Aura 4
(2, 27180, 68, 58), -- Paladin Hammer of Wrath 4
(2, 20773, 60, 59), -- Paladin Redemption 5
(2, 27137, 66, 59), -- Paladin Flash of Light 7
(2, 27139, 69, 59), -- Paladin Holy Wrath 3
(2, 27153, 70, 60), -- Paladin Fire Resistance Aura 4
(2, 27179, 70, 60), -- Paladin Holy Shield 4
(2, 32700, 70, 60), -- Paladin Avenger's Shield 3
(2, 33072, 70, 60), -- Paladin Holy Shock 5
(2, 27138, 68, 61), -- Paladin Exorcism 7
(2, 27150, 66, 62), -- Paladin Retribution Aura 6
(2, 48816, 72, 62), -- Paladin Holy Wrath 4
(2, 27142, 65, 63), -- Paladin Blessing of Wisdom 7
(2, 27143, 65, 63), -- Paladin Greater Blessing of Wisdom 3
(2, 27173, 70, 63), -- Paladin Consecration 6
(2, 27154, 69, 64), -- Paladin Lay on Hands 4
(2, 48805, 74, 64), -- Paladin Hammer of Wrath 5
(2, 48824, 75, 65), -- Paladin Holy Shock 6
(2, 48826, 75, 65), -- Paladin Avenger's Shield 4
(2, 48951, 75, 65), -- Paladin Holy Shield 5
(2, 48800, 73, 66), -- Paladin Exorcism 8
(2, 48943, 76, 66), -- Paladin Shadow Resistance Aura 5
(2, 48784, 74, 67), -- Paladin Flash of Light 8
(2, 48945, 77, 67), -- Paladin Frost Resistance Aura 5
(2, 27140, 70, 68), -- Paladin Blessing of Might 8
(2, 27141, 70, 68), -- Paladin Greater Blessing of Might 3
(2, 48817, 78, 68), -- Paladin Holy Wrath 5
(2, 48818, 75, 68), -- Paladin Consecration 7
(2, 48947, 78, 68), -- Paladin Fire Resistance Aura 5
(2, 48935, 71, 69), -- Paladin Blessing of Wisdom 8
(2, 48937, 71, 69), -- Paladin Greater Blessing of Wisdom 4
(2, 48806, 80, 70), -- Paladin Hammer of Wrath 6
(2, 48825, 80, 70), -- Paladin Holy Shock 7
(2, 48827, 80, 70), -- Paladin Avenger's Shield 5
(2, 48952, 80, 70), -- Paladin Holy Shield 6
(2, 48931, 73, 71), -- Paladin Blessing of Might 9
(2, 48933, 73, 71), -- Paladin Greater Blessing of Might 4
(2, 48949, 72, 71), -- Paladin Redemption 6
(2, 48785, 79, 72), -- Paladin Flash of Light 9
(2, 48801, 79, 72), -- Paladin Exorcism 9
(2, 54043, 76, 72), -- Paladin Retribution Aura 7
(2, 48788, 78, 73), -- Paladin Lay on Hands 5
(2, 48819, 80, 73), -- Paladin Consecration 8
(2, 48936, 77, 75), -- Paladin Blessing of Wisdom 9
(2, 48938, 77, 75), -- Paladin Greater Blessing of Wisdom 5
(2, 48932, 79, 77), -- Paladin Blessing of Might 10
(2, 48934, 79, 77), -- Paladin Greater Blessing of Might 5
(2, 48950, 79, 78), -- Paladin Redemption 7
(3, 1494, 2, 1), -- Hunter Track Beasts
(3, 1978, 4, 2), -- Hunter Serpent Sting 1
(3, 13163, 4, 2), -- Hunter Aspect of the Monkey
(3, 1130, 6, 3), -- Hunter Hunter's Mark 1
(3, 3044, 6, 3), -- Hunter Arcane Shot 1
(3, 3127, 8, 4), -- Hunter Parry
(3, 5116, 8, 4), -- Hunter Concussive Shot
(3, 14260, 8, 4), -- Hunter Raptor Strike 2
(3, 13165, 10, 5), -- Hunter Aspect of the Hawk 1
(3, 13549, 10, 5), -- Hunter Serpent Sting 2
(3, 19883, 10, 5), -- Hunter Track Humanoids
(3, 136, 12, 11), -- Hunter Mend Pet 1
(3, 2974, 12, 11), -- Hunter Wing Clip
(3, 14281, 12, 11), -- Hunter Arcane Shot 2
(3, 20736, 12, 11), -- Hunter Distracting Shot
(3, 1002, 14, 12), -- Hunter Eyes of the Beast
(3, 1495, 16, 12), -- Hunter Mongoose Bite 1
(3, 1513, 14, 12), -- Hunter Scare Beast 1
(3, 2643, 18, 12), -- Hunter Multi-Shot 1
(3, 5118, 16, 12), -- Hunter Aspect of the Cheetah
(3, 6197, 14, 12), -- Hunter Eagle Eye
(3, 13550, 18, 12), -- Hunter Serpent Sting 3
(3, 13795, 16, 12), -- Hunter Immolation Trap 1
(3, 14261, 16, 12), -- Hunter Raptor Strike 3
(3, 14318, 18, 12), -- Hunter Aspect of the Hawk 2
(3, 19884, 18, 12), -- Hunter Track Undead
(3, 674, 20, 13), -- Hunter Dual Wield
(3, 781, 20, 13), -- Hunter Disengage
(3, 1499, 20, 13), -- Hunter Freezing Trap 1
(3, 3043, 22, 13), -- Hunter Scorpid Sting
(3, 3111, 20, 13), -- Hunter Mend Pet 2
(3, 14282, 20, 13), -- Hunter Arcane Shot 3
(3, 34074, 20, 13), -- Hunter Aspect of the Viper
(3, 1462, 24, 14), -- Hunter Beast Lore
(3, 3045, 26, 14), -- Hunter Rapid Fire
(3, 19880, 26, 14), -- Hunter Track Elementals
(3, 19885, 24, 14), -- Hunter Track Hidden
(3, 5384, 30, 15), -- Hunter Feign Death
(3, 13161, 30, 15), -- Hunter Aspect of the Beast
(3, 13809, 28, 15), -- Hunter Frost Trap
(3, 1543, 32, 16), -- Hunter Flare
(3, 13813, 34, 16), -- Hunter Explosive Trap 1
(3, 19878, 32, 16), -- Hunter Track Demons
(3, 1510, 40, 17), -- Hunter Volley 1
(3, 3034, 36, 17), -- Hunter Viper Sting
(3, 8737, 40, 17), -- Hunter Mail
(3, 13159, 40, 17), -- Hunter Aspect of the Pack
(3, 19882, 40, 17), -- Hunter Track Giants
(3, 20043, 46, 18), -- Hunter Aspect of the Wild 1
(3, 14323, 22, 19), -- Hunter Hunter's Mark 2
(3, 19879, 50, 19), -- Hunter Track Dragonkin
(3, 56641, 50, 19), -- Hunter Steady Shot 1
(3, 19263, 60, 20), -- Hunter Deterrence
(3, 19801, 60, 20), -- Hunter Tranquilizing Shot
(3, 20900, 28, 21), -- Hunter Aimed Shot 2
(3, 14302, 26, 22), -- Hunter Immolation Trap 2
(3, 14319, 28, 23), -- Hunter Aspect of the Hawk 3
(3, 13551, 26, 24), -- Hunter Serpent Sting 4
(3, 14288, 30, 24), -- Hunter Multi-Shot 2
(3, 14283, 28, 25), -- Hunter Arcane Shot 4
(3, 14269, 30, 26), -- Hunter Mongoose Bite 2
(3, 3661, 28, 27), -- Hunter Mend Pet 3
(3, 14326, 30, 28), -- Hunter Scare Beast 2
(3, 20901, 36, 29), -- Hunter Aimed Shot 3
(3, 13552, 34, 32), -- Hunter Serpent Sting 5
(3, 14303, 36, 32), -- Hunter Immolation Trap 3
(3, 20909, 42, 32), -- Hunter Counterattack 2
(3, 14284, 36, 33), -- Hunter Arcane Shot 5
(3, 14310, 40, 33), -- Hunter Freezing Trap 2
(3, 14320, 38, 33), -- Hunter Aspect of the Hawk 4
(3, 14316, 44, 34), -- Hunter Explosive Trap 2
(3, 3662, 36, 35), -- Hunter Mend Pet 4
(3, 14289, 42, 36), -- Hunter Multi-Shot 3
(3, 14324, 40, 37), -- Hunter Hunter's Mark 3
(3, 20902, 44, 37), -- Hunter Aimed Shot 4
(3, 13553, 42, 40), -- Hunter Serpent Sting 6
(3, 14270, 44, 40), -- Hunter Mongoose Bite 3
(3, 14294, 50, 40), -- Hunter Volley 2
(3, 24132, 50, 40), -- Hunter Wyvern Sting 2
(3, 14285, 44, 41), -- Hunter Arcane Shot 6
(3, 14304, 46, 42), -- Hunter Immolation Trap 4
(3, 13542, 44, 43), -- Hunter Mend Pet 5
(3, 14321, 48, 43), -- Hunter Aspect of the Hawk 5
(3, 14317, 54, 44), -- Hunter Explosive Trap 3
(3, 14327, 46, 44), -- Hunter Scare Beast 3
(3, 20910, 54, 44), -- Hunter Counterattack 3
(3, 20903, 52, 45), -- Hunter Aimed Shot 5
(3, 20190, 56, 46), -- Hunter Aspect of the Wild 2
(3, 63668, 57, 47), -- Hunter Black Arrow 2
(3, 13554, 50, 48), -- Hunter Serpent Sting 7
(3, 14290, 54, 48), -- Hunter Multi-Shot 4
(3, 14295, 58, 48), -- Hunter Volley 3
(3, 14286, 52, 49), -- Hunter Arcane Shot 7
(3, 24133, 60, 50), -- Hunter Wyvern Sting 3
(3, 13543, 52, 51), -- Hunter Mend Pet 6
(3, 27025, 61, 51), -- Hunter Explosive Trap 4
(3, 14305, 56, 52), -- Hunter Immolation Trap 5
(3, 34120, 62, 52), -- Hunter Steady Shot 2
(3, 14311, 60, 53), -- Hunter Freezing Trap 3
(3, 14322, 58, 53), -- Hunter Aspect of the Hawk 6
(3, 20904, 60, 53), -- Hunter Aimed Shot 6
(3, 63669, 63, 53), -- Hunter Black Arrow 3
(3, 14271, 58, 54), -- Hunter Mongoose Bite 4
(3, 25294, 60, 54), -- Hunter Multi-Shot 5
(3, 14325, 58, 55), -- Hunter Hunter's Mark 4
(3, 25296, 60, 55), -- Hunter Aspect of the Hawk 7
(3, 13555, 58, 56), -- Hunter Serpent Sting 8
(3, 27067, 66, 56), -- Hunter Counterattack 4
(3, 14287, 60, 57), -- Hunter Arcane Shot 8
(3, 27022, 67, 57), -- Hunter Volley 4
(3, 25295, 60, 58), -- Hunter Serpent Sting 9
(3, 27045, 68, 58), -- Hunter Aspect of the Wild 3
(3, 13544, 60, 59), -- Hunter Mend Pet 7
(3, 63670, 69, 59), -- Hunter Black Arrow 4
(3, 27068, 70, 60), -- Hunter Wyvern Sting 4
(3, 60051, 70, 60), -- Hunter Explosive Shot 2
(3, 27021, 67, 61), -- Hunter Multi-Shot 6
(3, 27023, 65, 61), -- Hunter Immolation Trap 6
(3, 49051, 71, 61), -- Hunter Steady Shot 3
(3, 49066, 71, 61), -- Hunter Explosive Trap 5
(3, 48998, 72, 62), -- Hunter Counterattack 5
(3, 27044, 68, 63), -- Hunter Aspect of the Hawk 8
(3, 27065, 70, 63), -- Hunter Aimed Shot 7
(3, 58431, 74, 64), -- Hunter Volley 5
(3, 27016, 67, 65), -- Hunter Serpent Sting 10
(3, 49011, 75, 65), -- Hunter Wyvern Sting 5
(3, 60052, 75, 65), -- Hunter Explosive Shot 3
(3, 63671, 75, 65), -- Hunter Black Arrow 5
(3, 27019, 69, 66), -- Hunter Arcane Shot 9
(3, 36916, 70, 66), -- Hunter Mongoose Bite 5
(3, 49071, 76, 66), -- Hunter Aspect of the Wild 4
(3, 27046, 68, 67), -- Hunter Mend Pet 8
(3, 49052, 77, 67), -- Hunter Steady Shot 4
(3, 49067, 77, 67), -- Hunter Explosive Trap 6
(3, 48999, 78, 68), -- Hunter Counterattack 6
(3, 49047, 74, 68), -- Hunter Multi-Shot 7
(3, 49049, 75, 68), -- Hunter Aimed Shot 8
(3, 49055, 72, 68), -- Hunter Immolation Trap 7
(3, 49012, 80, 70), -- Hunter Wyvern Sting 6
(3, 49044, 73, 70), -- Hunter Arcane Shot 10
(3, 58434, 80, 70), -- Hunter Volley 6
(3, 60053, 80, 70), -- Hunter Explosive Shot 4
(3, 63672, 80, 70), -- Hunter Black Arrow 6
(3, 49000, 73, 71), -- Hunter Serpent Sting 11
(3, 48989, 74, 73), -- Hunter Mend Pet 9
(3, 49050, 80, 73), -- Hunter Aimed Shot 9
(3, 53338, 76, 73), -- Hunter Hunter's Mark 5
(3, 49048, 80, 74), -- Hunter Multi-Shot 8
(3, 49056, 78, 74), -- Hunter Immolation Trap 8
(3, 49045, 79, 76), -- Hunter Arcane Shot 11
(3, 53339, 80, 76), -- Hunter Mongoose Bite 6
(3, 49001, 79, 77), -- Hunter Serpent Sting 12
(3, 48990, 80, 79), -- Hunter Mend Pet 10
(4, 53, 4, 2), -- Rogue Backstab 1
(4, 921, 4, 2), -- Rogue Pick Pocket
(4, 1757, 6, 3), -- Rogue Sinister Strike 2
(4, 1776, 6, 3), -- Rogue Gouge
(4, 5277, 8, 4), -- Rogue Evasion 1
(4, 6760, 8, 4), -- Rogue Eviscerate 2
(4, 674, 10, 5), -- Rogue Dual Wield
(4, 2983, 10, 5), -- Rogue Sprint 1
(4, 5171, 10, 5), -- Rogue Slice and Dice 1
(4, 6770, 10, 5), -- Rogue Sap 1
(4, 1766, 12, 11), -- Rogue Kick
(4, 2589, 12, 11), -- Rogue Backstab 2
(4, 3127, 12, 11), -- Rogue Parry
(4, 703, 14, 12), -- Rogue Garrote 1
(4, 1758, 14, 12), -- Rogue Sinister Strike 3
(4, 1804, 16, 12), -- Rogue Pick Lock
(4, 1966, 16, 12), -- Rogue Feint 1
(4, 6761, 16, 12), -- Rogue Eviscerate 3
(4, 8647, 14, 12), -- Rogue Expose Armor
(4, 8676, 18, 12), -- Rogue Ambush 1
(4, 1725, 22, 13), -- Rogue Distract
(4, 1856, 22, 13), -- Rogue Vanish 1
(4, 1943, 20, 13), -- Rogue Rupture 1
(4, 2590, 20, 13), -- Rogue Backstab 3
(4, 51722, 20, 13), -- Rogue Dismantle
(4, 1833, 26, 14), -- Rogue Cheap Shot
(4, 2836, 24, 14), -- Rogue Detect Traps
(4, 408, 30, 15), -- Rogue Kidney Shot 1
(4, 1842, 30, 15), -- Rogue Disarm Trap
(4, 2094, 34, 16), -- Rogue Blind
(4, 1860, 40, 17), -- Rogue Safe Fall
(4, 8631, 22, 20), -- Rogue Garrote 2
(4, 8724, 26, 20), -- Rogue Ambush 2
(4, 8639, 28, 21), -- Rogue Rupture 2
(4, 2070, 28, 23), -- Rogue Sap 2
(4, 6768, 28, 24), -- Rogue Feint 2
(4, 2591, 28, 26), -- Rogue Backstab 4
(4, 8632, 30, 28), -- Rogue Garrote 3
(4, 8725, 34, 28), -- Rogue Ambush 3
(4, 8640, 36, 29), -- Rogue Rupture 3
(4, 8696, 34, 29), -- Rogue Sprint 2
(4, 1857, 42, 33), -- Rogue Vanish 2
(4, 8721, 36, 34), -- Rogue Backstab 5
(4, 8633, 38, 36), -- Rogue Garrote 4
(4, 8637, 40, 36), -- Rogue Feint 3
(4, 11267, 42, 36), -- Rogue Ambush 4
(4, 17347, 46, 36), -- Rogue Hemorrhage 2
(4, 6774, 42, 37), -- Rogue Slice and Dice 2
(4, 11273, 44, 37), -- Rogue Rupture 4
(4, 8643, 50, 40), -- Rogue Kidney Shot 2
(4, 34411, 50, 40), -- Rogue Mutilate 2
(4, 11279, 44, 42), -- Rogue Backstab 6
(4, 11297, 48, 43), -- Rogue Sap 3
(4, 11268, 50, 44), -- Rogue Ambush 5
(4, 11289, 46, 44), -- Rogue Garrote 5
(4, 11274, 52, 45), -- Rogue Rupture 5
(4, 26669, 50, 46), -- Rogue Evasion 2
(4, 11303, 52, 48), -- Rogue Feint 4
(4, 17348, 58, 48), -- Rogue Hemorrhage 3
(4, 11280, 52, 50), -- Rogue Backstab 7
(4, 34412, 60, 50), -- Rogue Mutilate 3
(4, 11269, 58, 52), -- Rogue Ambush 6
(4, 11290, 54, 52), -- Rogue Garrote 6
(4, 11275, 60, 53), -- Rogue Rupture 6
(4, 11305, 58, 53), -- Rogue Sprint 3
(4, 26889, 62, 53), -- Rogue Vanish 3
(4, 25302, 60, 56), -- Rogue Feint 5
(4, 11281, 60, 58), -- Rogue Backstab 8
(4, 25300, 60, 58), -- Rogue Backstab 9
(4, 26839, 61, 59), -- Rogue Garrote 7
(4, 26864, 70, 60), -- Rogue Hemorrhage 4
(4, 27441, 66, 60), -- Rogue Ambush 7
(4, 27448, 64, 60), -- Rogue Feint 6
(4, 34413, 70, 60), -- Rogue Mutilate 4
(4, 26867, 68, 61), -- Rogue Rupture 7
(4, 48689, 70, 64), -- Rogue Ambush 8
(4, 48663, 75, 65), -- Rogue Mutilate 5
(4, 26863, 68, 66), -- Rogue Backstab 10
(4, 51724, 71, 66), -- Rogue Sap 4
(4, 48671, 74, 67), -- Rogue Rupture 8
(4, 26884, 70, 68), -- Rogue Garrote 8
(4, 48658, 72, 68), -- Rogue Feint 7
(4, 48690, 75, 69), -- Rogue Ambush 9
(4, 48660, 80, 70), -- Rogue Hemorrhage 5
(4, 48666, 80, 70), -- Rogue Mutilate 6
(4, 48656, 74, 72), -- Rogue Backstab 11
(4, 48672, 79, 72), -- Rogue Rupture 9
(4, 48675, 75, 73), -- Rogue Garrote 9
(4, 48659, 78, 74), -- Rogue Feint 8
(4, 48691, 80, 74), -- Rogue Ambush 10
(4, 48657, 80, 78), -- Rogue Backstab 12
(4, 48676, 80, 78), -- Rogue Garrote 10
(5, 589, 4, 2), -- Priest Shadow Word: Pain 1
(5, 2052, 4, 2), -- Priest Lesser Heal 2
(5, 17, 6, 3), -- Priest Power Word: Shield 1
(5, 591, 6, 3), -- Priest Smite 2
(5, 139, 8, 4), -- Priest Renew 1
(5, 586, 8, 4), -- Priest Fade
(5, 594, 10, 5), -- Priest Shadow Word: Pain 2
(5, 2006, 10, 5), -- Priest Resurrection 1
(5, 2053, 10, 5), -- Priest Lesser Heal 3
(5, 8092, 10, 5), -- Priest Mind Blast 1
(5, 588, 12, 11), -- Priest Inner Fire 1
(5, 592, 12, 11), -- Priest Power Word: Shield 2
(5, 1244, 12, 11), -- Priest Power Word: Fortitude 2
(5, 527, 18, 12), -- Priest Dispel Magic 1
(5, 528, 14, 12), -- Priest Cure Disease
(5, 598, 14, 12), -- Priest Smite 3
(5, 600, 18, 12), -- Priest Power Word: Shield 3
(5, 970, 18, 12), -- Priest Shadow Word: Pain 3
(5, 2054, 16, 12), -- Priest Heal 1
(5, 6074, 14, 12), -- Priest Renew 2
(5, 8102, 16, 12), -- Priest Mind Blast 2
(5, 8122, 14, 12), -- Priest Psychic Scream 1
(5, 453, 20, 13), -- Priest Mind Soothe
(5, 2061, 20, 13), -- Priest Flash Heal 1
(5, 2096, 22, 13), -- Priest Mind Vision 1
(5, 2944, 20, 13), -- Priest Devouring Plague 1
(5, 6075, 20, 13), -- Priest Renew 3
(5, 6346, 20, 13), -- Priest Fear Ward
(5, 7128, 20, 13), -- Priest Inner Fire 2
(5, 9484, 20, 13), -- Priest Shackle Undead 1
(5, 14914, 20, 13), -- Priest Holy Fire 1
(5, 15237, 20, 13), -- Priest Holy Nova 1
(5, 8129, 24, 14), -- Priest Mana Burn
(5, 596, 30, 15), -- Priest Prayer of Healing 1
(5, 605, 30, 15), -- Priest Mind Control
(5, 976, 30, 15), -- Priest Shadow Protection 1
(5, 14752, 30, 15), -- Priest Divine Spirit 1
(5, 552, 32, 16), -- Priest Abolish Disease
(5, 1706, 34, 16), -- Priest Levitate
(5, 2010, 22, 17), -- Priest Resurrection 2
(5, 2060, 40, 17), -- Priest Greater Heal 1
(5, 8103, 22, 17), -- Priest Mind Blast 3
(5, 15262, 24, 17), -- Priest Holy Fire 2
(5, 2055, 22, 18), -- Priest Heal 2
(5, 21562, 48, 18), -- Priest Prayer of Fortitude 1
(5, 9472, 26, 19), -- Priest Flash Heal 2
(5, 19238, 26, 19), -- Priest Desperate Prayer 2
(5, 27683, 56, 19), -- Priest Prayer of Shadow Protection 1
(5, 27681, 60, 20), -- Priest Prayer of Spirit 1
(5, 3747, 24, 21), -- Priest Power Word: Shield 4
(5, 15430, 28, 21), -- Priest Holy Nova 2
(5, 17311, 28, 21), -- Priest Mind Flay 2
(5, 19276, 28, 21), -- Priest Devouring Plague 2
(5, 6076, 26, 22), -- Priest Renew 4
(5, 8104, 28, 23), -- Priest Mind Blast 4
(5, 15263, 30, 23), -- Priest Holy Fire 3
(5, 992, 26, 24), -- Priest Shadow Word: Pain 4
(5, 6063, 28, 24), -- Priest Heal 3
(5, 9473, 32, 25), -- Priest Flash Heal 3
(5, 8124, 28, 26), -- Priest Psychic Scream 2
(5, 6065, 30, 27), -- Priest Power Word: Shield 5
(5, 19240, 34, 27), -- Priest Desperate Prayer 3
(5, 6077, 32, 28), -- Priest Renew 5
(5, 602, 30, 29), -- Priest Inner Fire 3
(5, 8105, 34, 29), -- Priest Mind Blast 5
(5, 10880, 34, 29), -- Priest Resurrection 3
(5, 15264, 36, 29), -- Priest Holy Fire 4
(5, 15431, 36, 29), -- Priest Holy Nova 3
(5, 17312, 36, 29), -- Priest Mind Flay 3
(5, 19277, 36, 29), -- Priest Devouring Plague 3
(5, 988, 36, 30), -- Priest Dispel Magic 2
(5, 996, 40, 30), -- Priest Prayer of Healing 2
(5, 6064, 34, 30), -- Priest Heal 4
(5, 14818, 40, 30), -- Priest Divine Spirit 2
(5, 9474, 38, 31), -- Priest Flash Heal 4
(5, 2767, 34, 32), -- Priest Shadow Word: Pain 5
(5, 10957, 42, 32), -- Priest Shadow Protection 2
(5, 6066, 36, 33), -- Priest Power Word: Shield 6
(5, 9485, 40, 33), -- Priest Shackle Undead 2
(5, 6078, 38, 34), -- Priest Renew 6
(5, 8106, 40, 35), -- Priest Mind Blast 6
(5, 10909, 44, 35), -- Priest Mind Vision 2
(5, 15265, 42, 35), -- Priest Holy Fire 5
(5, 19241, 42, 35), -- Priest Desperate Prayer 4
(5, 10963, 46, 36), -- Priest Greater Heal 2
(5, 10915, 44, 37), -- Priest Flash Heal 5
(5, 17313, 44, 37), -- Priest Mind Flay 4
(5, 19278, 44, 37), -- Priest Devouring Plague 4
(5, 27799, 44, 37), -- Priest Holy Nova 4
(5, 1006, 40, 39), -- Priest Inner Fire 4
(5, 10898, 42, 39), -- Priest Power Word: Shield 7
(5, 10888, 42, 40), -- Priest Psychic Scream 3
(5, 10892, 42, 40), -- Priest Shadow Word: Pain 6
(5, 10927, 44, 40), -- Priest Renew 7
(5, 10960, 50, 40), -- Priest Prayer of Healing 3
(5, 14819, 50, 40), -- Priest Divine Spirit 3
(5, 27870, 50, 40), -- Priest Lightwell 2
(5, 10881, 46, 41), -- Priest Resurrection 4
(5, 10945, 46, 41), -- Priest Mind Blast 7
(5, 15266, 48, 41), -- Priest Holy Fire 6
(5, 10964, 52, 42), -- Priest Greater Heal 3
(5, 10916, 50, 43), -- Priest Flash Heal 6
(5, 19242, 50, 43), -- Priest Desperate Prayer 5
(5, 10899, 48, 45), -- Priest Power Word: Shield 8
(5, 17314, 52, 45), -- Priest Mind Flay 5
(5, 19279, 52, 45), -- Priest Devouring Plague 5
(5, 27800, 52, 45), -- Priest Holy Nova 5
(5, 10928, 50, 46), -- Priest Renew 8
(5, 10958, 56, 46), -- Priest Shadow Protection 3
(5, 34863, 56, 46), -- Priest Circle of Healing 2
(5, 10946, 52, 47), -- Priest Mind Blast 8
(5, 15267, 54, 47), -- Priest Holy Fire 7
(5, 10893, 50, 48), -- Priest Shadow Word: Pain 7
(5, 10965, 58, 48), -- Priest Greater Heal 4
(5, 10917, 56, 49), -- Priest Flash Heal 7
(5, 10951, 50, 49), -- Priest Inner Fire 5
(5, 10961, 60, 50), -- Priest Prayer of Healing 4
(5, 21564, 60, 50), -- Priest Prayer of Fortitude 2
(5, 25314, 60, 50), -- Priest Greater Heal 5
(5, 25316, 60, 50), -- Priest Prayer of Healing 5
(5, 27841, 60, 50), -- Priest Divine Spirit 4
(5, 27871, 60, 50), -- Priest Lightwell 3
(5, 34864, 60, 50), -- Priest Circle of Healing 3
(5, 34916, 60, 50), -- Priest Vampiric Touch 2
(5, 10900, 54, 51), -- Priest Power Word: Shield 9
(5, 19243, 58, 51), -- Priest Desperate Prayer 6
(5, 10929, 56, 52), -- Priest Renew 9
(5, 10947, 58, 53), -- Priest Mind Blast 9
(5, 10955, 60, 53), -- Priest Shackle Undead 3
(5, 15261, 60, 53), -- Priest Holy Fire 8
(5, 18807, 60, 53), -- Priest Mind Flay 6
(5, 19280, 60, 53), -- Priest Devouring Plague 6
(5, 20770, 58, 53), -- Priest Resurrection 5
(5, 25210, 63, 53), -- Priest Greater Heal 6
(5, 27801, 60, 53), -- Priest Holy Nova 6
(5, 10890, 56, 54), -- Priest Psychic Scream 4
(5, 25233, 61, 54), -- Priest Flash Heal 8
(5, 34865, 65, 55), -- Priest Circle of Healing 4
(5, 10894, 58, 56), -- Priest Shadow Word: Pain 8
(5, 25315, 60, 56), -- Priest Renew 10
(5, 10901, 60, 57), -- Priest Power Word: Shield 10
(5, 25213, 68, 58), -- Priest Greater Heal 7
(5, 25308, 68, 58), -- Priest Prayer of Healing 6
(5, 25372, 63, 58), -- Priest Mind Blast 10
(5, 25433, 68, 58), -- Priest Shadow Protection 4
(5, 10952, 60, 59), -- Priest Inner Fire 6
(5, 25384, 66, 59), -- Priest Holy Fire 9
(5, 25437, 66, 59), -- Priest Desperate Prayer 7
(5, 25235, 67, 60), -- Priest Flash Heal 9
(5, 25312, 70, 60), -- Priest Divine Spirit 5
(5, 25392, 70, 60), -- Priest Prayer of Fortitude 3
(5, 28275, 70, 60), -- Priest Lightwell 4
(5, 32999, 70, 60), -- Priest Prayer of Spirit 2
(5, 34866, 70, 60), -- Priest Circle of Healing 5
(5, 34917, 70, 60), -- Priest Vampiric Touch 3
(5, 39374, 70, 60), -- Priest Prayer of Shadow Protection 2
(5, 53005, 70, 60), -- Priest Penance 2
(5, 25221, 65, 61), -- Priest Renew 11
(5, 25331, 68, 61), -- Priest Holy Nova 7
(5, 25387, 68, 61), -- Priest Mind Flay 7
(5, 25467, 68, 61), -- Priest Devouring Plague 7
(5, 25217, 65, 62), -- Priest Power Word: Shield 11
(5, 25367, 65, 63), -- Priest Shadow Word: Pain 9
(5, 25435, 68, 63), -- Priest Resurrection 6
(5, 48062, 73, 63), -- Priest Greater Heal 8
(5, 25375, 69, 64), -- Priest Mind Blast 11
(5, 48086, 75, 65), -- Priest Lightwell 5
(5, 48088, 75, 65), -- Priest Circle of Healing 6
(5, 48134, 72, 65), -- Priest Holy Fire 10
(5, 48159, 75, 65), -- Priest Vampiric Touch 4
(5, 53006, 75, 65), -- Priest Penance 3
(5, 25222, 70, 66), -- Priest Renew 12
(5, 48070, 73, 66), -- Priest Flash Heal 10
(5, 48072, 76, 66), -- Priest Prayer of Healing 7
(5, 48169, 76, 66), -- Priest Shadow Protection 5
(5, 48172, 73, 66), -- Priest Desperate Prayer 8
(5, 48299, 73, 66), -- Priest Devouring Plague 8
(5, 25218, 70, 67), -- Priest Power Word: Shield 12
(5, 48155, 74, 67), -- Priest Mind Flay 8
(5, 48170, 77, 67), -- Priest Prayer of Shadow Protection 3
(5, 25368, 70, 68), -- Priest Shadow Word: Pain 10
(5, 25431, 69, 68), -- Priest Inner Fire 7
(5, 48063, 78, 68), -- Priest Greater Heal 9
(5, 48077, 75, 68), -- Priest Holy Nova 8
(5, 48126, 74, 69), -- Priest Mind Blast 12
(5, 48040, 71, 70), -- Priest Inner Fire 8
(5, 48073, 80, 70), -- Priest Divine Spirit 6
(5, 48074, 80, 70), -- Priest Prayer of Spirit 3
(5, 48087, 80, 70), -- Priest Lightwell 6
(5, 48089, 80, 70), -- Priest Circle of Healing 7
(5, 48160, 80, 70), -- Priest Vampiric Touch 5
(5, 48162, 80, 70), -- Priest Prayer of Fortitude 4
(5, 53007, 80, 70), -- Priest Penance 4
(5, 48067, 75, 71), -- Priest Renew 13
(5, 48135, 78, 71), -- Priest Holy Fire 11
(5, 48065, 75, 72), -- Priest Power Word: Shield 13
(5, 48071, 79, 72), -- Priest Flash Heal 11
(5, 48300, 79, 72), -- Priest Devouring Plague 9
(5, 48078, 80, 73), -- Priest Holy Nova 9
(5, 48124, 75, 73), -- Priest Shadow Word: Pain 11
(5, 48156, 80, 73), -- Priest Mind Flay 9
(5, 48171, 78, 73), -- Priest Resurrection 7
(5, 48173, 80, 73), -- Priest Desperate Prayer 9
(5, 48127, 79, 74), -- Priest Mind Blast 13
(5, 48068, 80, 76), -- Priest Renew 14
(5, 48168, 77, 76), -- Priest Inner Fire 9
(5, 48066, 80, 77), -- Priest Power Word: Shield 14
(5, 48125, 80, 78), -- Priest Shadow Word: Pain 12
(7, 8042, 4, 2), -- Shaman Earth Shock 1
(7, 332, 6, 3), -- Shaman Healing Wave 2
(7, 2484, 6, 3), -- Shaman Earthbind Totem
(7, 324, 8, 4), -- Shaman Lightning Shield 1
(7, 529, 8, 4), -- Shaman Lightning Bolt 2
(7, 5730, 8, 4), -- Shaman Stoneclaw Totem 1
(7, 8018, 8, 4), -- Shaman Rockbiter Weapon 2
(7, 8044, 8, 4), -- Shaman Earth Shock 2
(7, 8024, 10, 5), -- Shaman Flametongue Weapon 1
(7, 8050, 10, 5), -- Shaman Flame Shock 1
(7, 8075, 10, 5), -- Shaman Strength of Earth Totem 1
(7, 370, 12, 11), -- Shaman Purge 1
(7, 547, 12, 11), -- Shaman Healing Wave 3
(7, 1535, 12, 11), -- Shaman Fire Nova 1
(7, 2008, 12, 11), -- Shaman Ancestral Spirit 1
(7, 325, 16, 12), -- Shaman Lightning Shield 2
(7, 526, 16, 12), -- Shaman Cure Toxins
(7, 548, 14, 12), -- Shaman Lightning Bolt 3
(7, 913, 18, 12), -- Shaman Healing Wave 4
(7, 2645, 16, 12), -- Shaman Ghost Wolf
(7, 6390, 18, 12), -- Shaman Stoneclaw Totem 2
(7, 8019, 16, 12), -- Shaman Rockbiter Weapon 3
(7, 8027, 18, 12), -- Shaman Flametongue Weapon 2
(7, 8045, 14, 12), -- Shaman Earth Shock 3
(7, 8052, 18, 12), -- Shaman Flame Shock 2
(7, 8143, 18, 12), -- Shaman Tremor Totem
(7, 8154, 14, 12), -- Shaman Stoneskin Totem 2
(7, 57994, 16, 12), -- Shaman Wind Shear
(7, 131, 22, 13), -- Shaman Water Breathing
(7, 915, 20, 13), -- Shaman Lightning Bolt 4
(7, 6363, 20, 13), -- Shaman Searing Totem 2
(7, 8004, 20, 13), -- Shaman Lesser Healing Wave 1
(7, 8033, 20, 13), -- Shaman Frostbrand Weapon 1
(7, 8056, 20, 13), -- Shaman Frost Shock 1
(7, 52127, 20, 13), -- Shaman Water Shield 1
(7, 5675, 26, 14), -- Shaman Mana Spring Totem 1
(7, 6196, 26, 14), -- Shaman Far Sight
(7, 8181, 24, 14), -- Shaman Frost Resistance Totem 1
(7, 8190, 26, 14), -- Shaman Magma Totem 1
(7, 546, 28, 15), -- Shaman Water Walking
(7, 556, 30, 15), -- Shaman Astral Recall
(7, 8177, 30, 15), -- Shaman Grounding Totem
(7, 8184, 28, 15), -- Shaman Fire Resistance Totem 1
(7, 8227, 28, 15), -- Shaman Flametongue Totem 1
(7, 8232, 30, 15), -- Shaman Windfury Weapon 1
(7, 10595, 30, 15), -- Shaman Nature Resistance Totem 1
(7, 20608, 30, 15), -- Shaman Reincarnation
(7, 51730, 30, 15), -- Shaman Earthliving Weapon 1
(7, 66842, 30, 15), -- Shaman Call of the Elements
(7, 421, 32, 16), -- Shaman Chain Lightning 1
(7, 6495, 34, 16), -- Shaman Sentry Totem
(7, 8512, 32, 16), -- Shaman Windfury Totem
(7, 1064, 40, 17), -- Shaman Chain Heal 1
(7, 8170, 38, 17), -- Shaman Cleansing Totem
(7, 8737, 40, 17), -- Shaman Mail
(7, 66843, 40, 17), -- Shaman Call of the Ancestors
(7, 8160, 24, 19), -- Shaman Strength of Earth Totem 2
(7, 66844, 50, 19), -- Shaman Call of the Spirits
(7, 905, 24, 20), -- Shaman Lightning Shield 3
(7, 8008, 28, 21), -- Shaman Lesser Healing Wave 2
(7, 8030, 26, 21), -- Shaman Flametongue Weapon 3
(7, 8038, 28, 21), -- Shaman Frostbrand Weapon 2
(7, 8498, 22, 21), -- Shaman Fire Nova 2
(7, 52129, 28, 21), -- Shaman Water Shield 2
(7, 8046, 24, 22), -- Shaman Earth Shock 4
(7, 8155, 24, 22), -- Shaman Stoneskin Totem 3
(7, 6375, 30, 23), -- Shaman Healing Stream Totem 2
(7, 8053, 28, 23), -- Shaman Flame Shock 3
(7, 20609, 24, 23), -- Shaman Ancestral Spirit 2
(7, 6391, 28, 24), -- Shaman Stoneclaw Totem 3
(7, 6364, 30, 25), -- Shaman Searing Totem 3
(7, 10495, 36, 26), -- Shaman Mana Spring Totem 2
(7, 10585, 36, 26), -- Shaman Magma Totem 2
(7, 8058, 34, 27), -- Shaman Frost Shock 2
(7, 52131, 34, 27), -- Shaman Water Shield 3
(7, 945, 32, 28), -- Shaman Lightning Shield 4
(7, 8249, 38, 28), -- Shaman Flametongue Totem 2
(7, 10478, 38, 28), -- Shaman Frost Resistance Totem 2
(7, 8010, 36, 29), -- Shaman Lesser Healing Wave 3
(7, 930, 40, 30), -- Shaman Chain Lightning 2
(7, 8235, 40, 30), -- Shaman Windfury Weapon 2
(7, 51988, 40, 30), -- Shaman Earthliving Weapon 2
(7, 8012, 32, 31), -- Shaman Purge 2
(7, 8499, 32, 31), -- Shaman Fire Nova 3
(7, 10456, 38, 31), -- Shaman Frostbrand Weapon 3
(7, 16339, 36, 31), -- Shaman Flametongue Weapon 4
(7, 10406, 34, 32), -- Shaman Stoneskin Totem 4
(7, 10537, 42, 32), -- Shaman Fire Resistance Totem 2
(7, 6377, 40, 33), -- Shaman Healing Stream Totem 3
(7, 8161, 38, 33), -- Shaman Strength of Earth Totem 3
(7, 6392, 38, 34), -- Shaman Stoneclaw Totem 4
(7, 10412, 36, 34), -- Shaman Earth Shock 5
(7, 10600, 44, 34), -- Shaman Nature Resistance Totem 2
(7, 52134, 41, 34), -- Shaman Water Shield 4
(7, 6365, 40, 35), -- Shaman Searing Totem 4
(7, 10447, 40, 35), -- Shaman Flame Shock 4
(7, 20610, 36, 35), -- Shaman Ancestral Spirit 3
(7, 8134, 40, 36), -- Shaman Lightning Shield 5
(7, 10496, 46, 36), -- Shaman Mana Spring Totem 3
(7, 10586, 46, 36), -- Shaman Magma Totem 3
(7, 10622, 46, 36), -- Shaman Chain Heal 2
(7, 10466, 44, 37), -- Shaman Lesser Healing Wave 4
(7, 2860, 48, 38), -- Shaman Chain Lightning 3
(7, 10526, 48, 38), -- Shaman Flametongue Totem 3
(7, 10472, 46, 39), -- Shaman Frost Shock 3
(7, 10486, 50, 40), -- Shaman Windfury Weapon 3
(7, 51991, 50, 40), -- Shaman Earthliving Weapon 3
(7, 11314, 42, 41), -- Shaman Fire Nova 4
(7, 16341, 46, 41), -- Shaman Flametongue Weapon 5
(7, 16355, 48, 41), -- Shaman Frostbrand Weapon 4
(7, 52136, 48, 41), -- Shaman Water Shield 5
(7, 10407, 44, 42), -- Shaman Stoneskin Totem 5
(7, 10462, 50, 43), -- Shaman Healing Stream Totem 4
(7, 10427, 48, 44), -- Shaman Stoneclaw Totem 5
(7, 10431, 48, 44), -- Shaman Lightning Shield 6
(7, 10479, 54, 44), -- Shaman Frost Resistance Totem 3
(7, 10623, 54, 44), -- Shaman Chain Heal 3
(7, 10437, 50, 45), -- Shaman Searing Totem 5
(7, 10467, 52, 45), -- Shaman Lesser Healing Wave 5
(7, 10413, 48, 46), -- Shaman Earth Shock 6
(7, 10497, 56, 46), -- Shaman Mana Spring Totem 4
(7, 10587, 56, 46), -- Shaman Magma Totem 4
(7, 10605, 56, 46), -- Shaman Chain Lightning 4
(7, 10442, 52, 47), -- Shaman Strength of Earth Totem 4
(7, 10448, 52, 47), -- Shaman Flame Shock 5
(7, 20776, 48, 47), -- Shaman Ancestral Spirit 4
(7, 10538, 58, 48), -- Shaman Fire Resistance Totem 3
(7, 16387, 58, 48), -- Shaman Flametongue Totem 4
(7, 52138, 55, 48), -- Shaman Water Shield 6
(7, 10601, 60, 50), -- Shaman Nature Resistance Totem 3
(7, 16362, 60, 50), -- Shaman Windfury Weapon 4
(7, 32593, 60, 50), -- Shaman Earth Shield 2
(7, 51992, 60, 50), -- Shaman Earthliving Weapon 4
(7, 57720, 60, 50), -- Shaman Totem of Wrath 2
(7, 10473, 58, 51), -- Shaman Frost Shock 4
(7, 11315, 52, 51), -- Shaman Fire Nova 5
(7, 16342, 56, 51), -- Shaman Flametongue Weapon 6
(7, 16356, 58, 51), -- Shaman Frostbrand Weapon 5
(7, 25422, 61, 51), -- Shaman Chain Heal 4
(7, 10408, 54, 52), -- Shaman Stoneskin Totem 6
(7, 10432, 56, 52), -- Shaman Lightning Shield 7
(7, 10463, 60, 53), -- Shaman Healing Stream Totem 5
(7, 10468, 60, 53), -- Shaman Lesser Healing Wave 6
(7, 25439, 63, 53), -- Shaman Chain Lightning 5
(7, 10428, 58, 54), -- Shaman Stoneclaw Totem 6
(7, 10438, 60, 55), -- Shaman Searing Totem 6
(7, 24398, 62, 55), -- Shaman Water Shield 7
(7, 25361, 60, 55), -- Shaman Strength of Earth Totem 5
(7, 25552, 65, 55), -- Shaman Magma Totem 5
(7, 25570, 65, 55), -- Shaman Mana Spring Totem 5
(7, 29228, 60, 55), -- Shaman Flame Shock 6
(7, 25557, 67, 57), -- Shaman Flametongue Totem 5
(7, 25560, 67, 57), -- Shaman Frost Resistance Totem 4
(7, 10414, 60, 58), -- Shaman Earth Shock 7
(7, 25423, 68, 58), -- Shaman Chain Heal 5
(7, 25505, 68, 58), -- Shaman Windfury Weapon 5
(7, 25563, 68, 58), -- Shaman Fire Resistance Totem 4
(7, 20777, 60, 59), -- Shaman Ancestral Spirit 5
(7, 25420, 66, 59), -- Shaman Lesser Healing Wave 7
(7, 25469, 63, 59), -- Shaman Lightning Shield 8
(7, 25489, 64, 59), -- Shaman Flametongue Weapon 7
(7, 25500, 66, 59), -- Shaman Frostbrand Weapon 6
(7, 25574, 69, 59), -- Shaman Nature Resistance Totem 4
(7, 25442, 70, 60), -- Shaman Chain Lightning 6
(7, 25528, 65, 60), -- Shaman Strength of Earth Totem 6
(7, 25546, 61, 60), -- Shaman Fire Nova 6
(7, 32594, 70, 60), -- Shaman Earth Shield 3
(7, 51993, 70, 60), -- Shaman Earthliving Weapon 5
(7, 57721, 70, 60), -- Shaman Totem of Wrath 3
(7, 59156, 70, 60), -- Shaman Thunderstorm 2
(7, 61299, 70, 60), -- Shaman Riptide 2
(7, 25464, 68, 61), -- Shaman Frost Shock 5
(7, 25508, 63, 61), -- Shaman Stoneskin Totem 7
(7, 58649, 71, 61), -- Shaman Flametongue Totem 6
(7, 58771, 71, 61), -- Shaman Mana Spring Totem 6
(7, 58801, 71, 61), -- Shaman Windfury Weapon 6
(7, 25567, 69, 62), -- Shaman Healing Stream Totem 6
(7, 33736, 69, 62), -- Shaman Water Shield 8
(7, 25525, 67, 63), -- Shaman Stoneclaw Totem 7
(7, 58731, 73, 63), -- Shaman Magma Totem 6
(7, 25533, 69, 64), -- Shaman Searing Totem 7
(7, 49270, 74, 64), -- Shaman Chain Lightning 7
(7, 55458, 74, 64), -- Shaman Chain Heal 6
(7, 58755, 71, 64), -- Shaman Healing Stream Totem 7
(7, 58794, 71, 64), -- Shaman Frostbrand Weapon 7
(7, 25457, 70, 65), -- Shaman Flame Shock 7
(7, 49275, 72, 65), -- Shaman Lesser Healing Wave 8
(7, 49283, 75, 65), -- Shaman Earth Shield 4
(7, 58652, 75, 65), -- Shaman Flametongue Totem 7
(7, 58737, 75, 65), -- Shaman Fire Resistance Totem 5
(7, 58741, 75, 65), -- Shaman Frost Resistance Totem 5
(7, 58746, 75, 65), -- Shaman Nature Resistance Totem 5
(7, 59158, 75, 65), -- Shaman Thunderstorm 3
(7, 61300, 75, 65), -- Shaman Riptide 3
(7, 25472, 70, 66), -- Shaman Lightning Shield 9
(7, 49235, 73, 66), -- Shaman Frost Shock 6
(7, 58699, 71, 66), -- Shaman Searing Totem 8
(7, 58773, 76, 66), -- Shaman Mana Spring Totem 7
(7, 58785, 71, 66), -- Shaman Flametongue Weapon 8
(7, 58803, 76, 66), -- Shaman Windfury Weapon 7
(7, 25454, 69, 67), -- Shaman Earth Shock 8
(7, 58580, 71, 67), -- Shaman Stoneclaw Totem 8
(7, 25509, 70, 68), -- Shaman Stoneskin Totem 8
(7, 25590, 69, 68), -- Shaman Ancestral Spirit 6
(7, 58734, 78, 68), -- Shaman Magma Totem 7
(7, 25547, 70, 69), -- Shaman Fire Nova 7
(7, 57960, 76, 69), -- Shaman Water Shield 9
(7, 58756, 76, 69), -- Shaman Healing Stream Totem 8
(7, 58795, 76, 69), -- Shaman Frostbrand Weapon 8
(7, 49232, 75, 70), -- Shaman Flame Shock 8
(7, 49271, 80, 70), -- Shaman Chain Lightning 8
(7, 49276, 77, 70), -- Shaman Lesser Healing Wave 9
(7, 49284, 80, 70), -- Shaman Earth Shield 5
(7, 51994, 80, 70), -- Shaman Earthliving Weapon 6
(7, 55459, 80, 70), -- Shaman Chain Heal 7
(7, 57622, 75, 70), -- Shaman Strength of Earth Totem 7
(7, 57722, 80, 70), -- Shaman Totem of Wrath 4
(7, 58656, 80, 70), -- Shaman Flametongue Totem 8
(7, 58703, 75, 70), -- Shaman Searing Totem 9
(7, 58739, 80, 70), -- Shaman Fire Resistance Totem 6
(7, 58745, 80, 70), -- Shaman Frost Resistance Totem 6
(7, 58749, 80, 70), -- Shaman Nature Resistance Totem 6
(7, 58774, 80, 70), -- Shaman Mana Spring Totem 8
(7, 58804, 80, 70), -- Shaman Windfury Weapon 8
(7, 59159, 80, 70), -- Shaman Thunderstorm 4
(7, 61301, 80, 70), -- Shaman Riptide 4
(7, 49236, 78, 71), -- Shaman Frost Shock 7
(7, 49280, 75, 71), -- Shaman Lightning Shield 10
(7, 58581, 75, 71), -- Shaman Stoneclaw Totem 9
(7, 58751, 73, 71), -- Shaman Stoneskin Totem 9
(7, 58789, 76, 71), -- Shaman Flametongue Weapon 9
(7, 49230, 74, 72), -- Shaman Earth Shock 9
(7, 58757, 80, 73), -- Shaman Healing Stream Totem 9
(7, 58796, 80, 73), -- Shaman Frostbrand Weapon 9
(7, 58582, 78, 74), -- Shaman Stoneclaw Totem 10
(7, 61649, 75, 74), -- Shaman Fire Nova 8
(7, 49233, 80, 75), -- Shaman Flame Shock 9
(7, 58643, 80, 75), -- Shaman Strength of Earth Totem 8
(7, 58704, 80, 75), -- Shaman Searing Totem 10
(7, 58790, 80, 75), -- Shaman Flametongue Weapon 10
(7, 49281, 80, 76), -- Shaman Lightning Shield 11
(7, 58753, 78, 76), -- Shaman Stoneskin Totem 10
(7, 49231, 79, 77), -- Shaman Earth Shock 10
(7, 49277, 80, 79), -- Shaman Ancestral Spirit 7
(7, 61657, 80, 79), -- Shaman Fire Nova 9
(8, 116, 4, 2), -- Mage Frostbolt 1
(8, 5504, 4, 2), -- Mage Conjure Water 1
(8, 143, 6, 3), -- Mage Fireball 2
(8, 587, 6, 3), -- Mage Conjure Food 1
(8, 2136, 6, 3), -- Mage Fire Blast 1
(8, 118, 8, 4), -- Mage Polymorph 1
(8, 205, 8, 4), -- Mage Frostbolt 2
(8, 5143, 8, 4), -- Mage Arcane Missiles 1
(8, 122, 10, 5), -- Mage Frost Nova 1
(8, 5505, 10, 5), -- Mage Conjure Water 2
(8, 7300, 10, 5), -- Mage Frost Armor 2
(8, 130, 12, 11), -- Mage Slow Fall
(8, 145, 12, 11), -- Mage Fireball 3
(8, 597, 12, 11), -- Mage Conjure Food 2
(8, 604, 12, 11), -- Mage Dampen Magic 1
(8, 475, 18, 12), -- Mage Remove Curse
(8, 837, 14, 12), -- Mage Frostbolt 3
(8, 1008, 18, 12), -- Mage Amplify Magic 1
(8, 1449, 14, 12), -- Mage Arcane Explosion 1
(8, 1460, 14, 12), -- Mage Arcane Intellect 2
(8, 2120, 16, 12), -- Mage Flamestrike 1
(8, 2137, 14, 12), -- Mage Fire Blast 2
(8, 3140, 18, 12), -- Mage Fireball 4
(8, 5144, 16, 12), -- Mage Arcane Missiles 2
(8, 10, 20, 13), -- Mage Blizzard 1
(8, 543, 20, 13), -- Mage Fire Ward 1
(8, 1463, 20, 13), -- Mage Mana Shield 1
(8, 1953, 20, 13), -- Mage Blink
(8, 2948, 22, 13), -- Mage Scorch 1
(8, 3561, 20, 13), -- Mage Teleport: Stormwind
(8, 3562, 20, 13), -- Mage Teleport: Ironforge
(8, 3563, 20, 13), -- Mage Teleport: Undercity
(8, 3567, 20, 13), -- Mage Teleport: Orgrimmar
(8, 5506, 20, 13), -- Mage Conjure Water 3
(8, 6143, 22, 13), -- Mage Frost Ward 1
(8, 7301, 20, 13), -- Mage Frost Armor 3
(8, 7322, 20, 13), -- Mage Frostbolt 4
(8, 12051, 20, 13), -- Mage Evocation
(8, 12824, 20, 13), -- Mage Polymorph 2
(8, 32271, 20, 13), -- Mage Teleport: Exodar
(8, 32272, 20, 13), -- Mage Teleport: Silvermoon
(8, 49358, 20, 13), -- Mage Teleport: Stonard
(8, 49359, 20, 13), -- Mage Teleport: Theramore
(8, 120, 26, 14), -- Mage Cone of Cold 1
(8, 2139, 24, 14), -- Mage Counterspell
(8, 759, 28, 15), -- Mage Conjure Mana Gem 1
(8, 3565, 30, 15), -- Mage Teleport: Darnassus
(8, 3566, 30, 15), -- Mage Teleport: Thunder Bluff
(8, 7302, 30, 15), -- Mage Ice Armor 1
(8, 45438, 30, 15), -- Mage Ice Block
(8, 6117, 34, 16), -- Mage Mage Armor 1
(8, 10059, 40, 17), -- Mage Portal: Stormwind
(8, 11416, 40, 17), -- Mage Portal: Ironforge
(8, 11417, 40, 17), -- Mage Portal: Orgrimmar
(8, 11418, 40, 17), -- Mage Portal: Undercity
(8, 12505, 24, 17), -- Mage Pyroblast 2
(8, 32266, 40, 17), -- Mage Portal: Exodar
(8, 32267, 40, 17), -- Mage Portal: Silvermoon
(8, 49360, 35, 17), -- Mage Portal: Theramore
(8, 49361, 35, 17), -- Mage Portal: Stonard
(8, 990, 22, 19), -- Mage Conjure Food 3
(8, 2138, 22, 19), -- Mage Fire Blast 3
(8, 8444, 28, 19), -- Mage Scorch 2
(8, 11419, 50, 19), -- Mage Portal: Darnassus
(8, 11420, 50, 19), -- Mage Portal: Thunder Bluff
(8, 23028, 56, 19), -- Mage Arcane Brilliance 1
(8, 2121, 24, 20), -- Mage Flamestrike 2
(8, 5145, 24, 20), -- Mage Arcane Missiles 3
(8, 8437, 22, 20), -- Mage Arcane Explosion 2
(8, 33690, 60, 20), -- Mage Teleport: Shattrath
(8, 35715, 60, 20), -- Mage Teleport: Shattrath
(8, 865, 26, 21), -- Mage Frost Nova 2
(8, 6141, 28, 21), -- Mage Blizzard 2
(8, 8494, 28, 21), -- Mage Mana Shield 2
(8, 8450, 24, 23), -- Mage Dampen Magic 2
(8, 8457, 30, 23), -- Mage Fire Ward 2
(8, 8461, 32, 23), -- Mage Frost Ward 2
(8, 12522, 30, 23), -- Mage Pyroblast 3
(8, 8406, 26, 24), -- Mage Frostbolt 5
(8, 8455, 30, 24), -- Mage Amplify Magic 2
(8, 8492, 34, 24), -- Mage Cone of Cold 2
(8, 8445, 34, 25), -- Mage Scorch 3
(8, 13018, 36, 26), -- Mage Blast Wave 2
(8, 8412, 30, 27), -- Mage Fire Blast 4
(8, 3552, 38, 28), -- Mage Conjure Mana Gem 2
(8, 6127, 30, 28), -- Mage Conjure Water 4
(8, 8416, 32, 28), -- Mage Arcane Missiles 4
(8, 8422, 32, 28), -- Mage Flamestrike 3
(8, 8438, 30, 28), -- Mage Arcane Explosion 3
(8, 6129, 32, 29), -- Mage Conjure Food 4
(8, 8427, 36, 29), -- Mage Blizzard 3
(8, 8495, 36, 29), -- Mage Mana Shield 3
(8, 12523, 36, 29), -- Mage Pyroblast 4
(8, 7320, 40, 30), -- Mage Ice Armor 2
(8, 8407, 32, 30), -- Mage Frostbolt 6
(8, 8446, 40, 31), -- Mage Scorch 4
(8, 10159, 42, 32), -- Mage Cone of Cold 3
(8, 8458, 40, 33), -- Mage Fire Ward 3
(8, 8462, 42, 33), -- Mage Frost Ward 3
(8, 13019, 44, 34), -- Mage Blast Wave 3
(8, 6131, 40, 35), -- Mage Frost Nova 3
(8, 8413, 38, 35), -- Mage Fire Blast 5
(8, 8451, 36, 35), -- Mage Dampen Magic 3
(8, 12524, 42, 35), -- Mage Pyroblast 5
(8, 8408, 38, 36), -- Mage Frostbolt 7
(8, 8417, 40, 36), -- Mage Arcane Missiles 5
(8, 8423, 40, 36), -- Mage Flamestrike 4
(8, 8439, 38, 36), -- Mage Arcane Explosion 4
(8, 10169, 42, 36), -- Mage Amplify Magic 3
(8, 12825, 40, 36), -- Mage Polymorph 3
(8, 13031, 46, 36), -- Mage Ice Barrier 2
(8, 22782, 46, 36), -- Mage Mage Armor 2
(8, 10185, 44, 37), -- Mage Blizzard 4
(8, 10191, 44, 37), -- Mage Mana Shield 4
(8, 10205, 46, 37), -- Mage Scorch 5
(8, 10053, 48, 38), -- Mage Conjure Mana Gem 3
(8, 10138, 40, 38), -- Mage Conjure Water 5
(8, 10144, 42, 39), -- Mage Conjure Food 5
(8, 10160, 50, 40), -- Mage Cone of Cold 4
(8, 10219, 50, 40), -- Mage Ice Armor 3
(8, 12525, 48, 41), -- Mage Pyroblast 6
(8, 10179, 44, 42), -- Mage Frostbolt 8
(8, 13020, 52, 42), -- Mage Blast Wave 4
(8, 13032, 52, 42), -- Mage Ice Barrier 3
(8, 10177, 52, 43), -- Mage Frost Ward 4
(8, 10197, 46, 43), -- Mage Fire Blast 6
(8, 10206, 52, 43), -- Mage Scorch 6
(8, 10223, 50, 43), -- Mage Fire Ward 4
(8, 10201, 46, 44), -- Mage Arcane Explosion 5
(8, 10211, 48, 44), -- Mage Arcane Missiles 6
(8, 10215, 48, 44), -- Mage Flamestrike 5
(8, 10186, 52, 45), -- Mage Blizzard 5
(8, 10192, 52, 45), -- Mage Mana Shield 5
(8, 33041, 56, 46), -- Mage Dragon's Breath 2
(8, 10173, 48, 47), -- Mage Dampen Magic 4
(8, 12526, 54, 47), -- Mage Pyroblast 7
(8, 10054, 58, 48), -- Mage Conjure Mana Gem 4
(8, 10139, 50, 48), -- Mage Conjure Water 6
(8, 10161, 58, 48), -- Mage Cone of Cold 5
(8, 10170, 54, 48), -- Mage Amplify Magic 4
(8, 10180, 50, 48), -- Mage Frostbolt 9
(8, 13033, 58, 48), -- Mage Ice Barrier 4
(8, 22783, 58, 48), -- Mage Mage Armor 3
(8, 10145, 52, 49), -- Mage Conjure Food 6
(8, 10207, 58, 49), -- Mage Scorch 7
(8, 10230, 54, 49), -- Mage Frost Nova 4
(8, 10220, 60, 50), -- Mage Ice Armor 4
(8, 13021, 60, 50), -- Mage Blast Wave 5
(8, 10199, 54, 51), -- Mage Fire Blast 7
(8, 28609, 60, 51), -- Mage Frost Ward 5
(8, 10202, 54, 52), -- Mage Arcane Explosion 6
(8, 10212, 56, 52), -- Mage Arcane Missiles 7
(8, 10216, 56, 52), -- Mage Flamestrike 6
(8, 10187, 60, 53), -- Mage Blizzard 6
(8, 10193, 60, 53), -- Mage Mana Shield 6
(8, 10225, 60, 53), -- Mage Fire Ward 5
(8, 18809, 60, 53), -- Mage Pyroblast 8
(8, 10181, 56, 54), -- Mage Frostbolt 10
(8, 27134, 64, 54), -- Mage Ice Barrier 5
(8, 33042, 64, 54), -- Mage Dragon's Breath 3
(8, 27087, 65, 55), -- Mage Cone of Cold 6
(8, 27133, 65, 55), -- Mage Blast Wave 6
(8, 12826, 60, 56), -- Mage Polymorph 4
(8, 25345, 60, 56), -- Mage Arcane Missiles 8
(8, 27073, 65, 56), -- Mage Scorch 8
(8, 27130, 63, 57), -- Mage Amplify Magic 5
(8, 28612, 60, 57), -- Mage Conjure Food 7
(8, 10140, 60, 58), -- Mage Conjure Water 7
(8, 25304, 60, 58), -- Mage Frostbolt 11
(8, 27078, 61, 58), -- Mage Fire Blast 8
(8, 27101, 68, 58), -- Mage Conjure Mana Gem 5
(8, 10174, 60, 59), -- Mage Dampen Magic 5
(8, 27075, 63, 59), -- Mage Arcane Missiles 9
(8, 27124, 69, 59), -- Mage Ice Armor 5
(8, 27125, 69, 59), -- Mage Mage Armor 4
(8, 27132, 66, 59), -- Mage Pyroblast 9
(8, 27080, 62, 60), -- Mage Arcane Explosion 7
(8, 27086, 64, 60), -- Mage Flamestrike 7
(8, 27127, 70, 60), -- Mage Arcane Brilliance 2
(8, 33043, 70, 60), -- Mage Dragon's Breath 4
(8, 33405, 70, 60), -- Mage Ice Barrier 6
(8, 33933, 70, 60), -- Mage Blast Wave 7
(8, 44780, 70, 60), -- Mage Arcane Barrage 2
(8, 55359, 70, 60), -- Mage Living Bomb 2
(8, 27071, 63, 61), -- Mage Frostbolt 12
(8, 27074, 70, 61), -- Mage Scorch 9
(8, 27085, 68, 61), -- Mage Blizzard 7
(8, 27131, 68, 61), -- Mage Mana Shield 7
(8, 32796, 70, 61), -- Mage Frost Ward 6
(8, 43023, 71, 61), -- Mage Mage Armor 5
(8, 27088, 67, 62), -- Mage Frost Nova 5
(8, 27128, 69, 62), -- Mage Fire Ward 6
(8, 42930, 72, 62), -- Mage Cone of Cold 7
(8, 33938, 70, 63), -- Mage Pyroblast 10
(8, 33946, 69, 63), -- Mage Amplify Magic 6
(8, 37420, 65, 63), -- Mage Conjure Water 8
(8, 42858, 73, 64), -- Mage Scorch 10
(8, 38699, 69, 65), -- Mage Arcane Missiles 10
(8, 42944, 75, 65), -- Mage Blast Wave 8
(8, 42949, 75, 65), -- Mage Dragon's Breath 5
(8, 43038, 75, 65), -- Mage Ice Barrier 7
(8, 33944, 67, 66), -- Mage Dampen Magic 6
(8, 38704, 70, 66), -- Mage Arcane Missiles 11
(8, 42890, 73, 66), -- Mage Pyroblast 11
(8, 43019, 73, 66), -- Mage Mana Shield 8
(8, 27072, 69, 67), -- Mage Frostbolt 13
(8, 27079, 70, 67), -- Mage Fire Blast 9
(8, 33717, 70, 67), -- Mage Conjure Food 8
(8, 42939, 74, 67), -- Mage Blizzard 8
(8, 42985, 77, 67), -- Mage Conjure Mana Gem 6
(8, 27082, 70, 68), -- Mage Arcane Explosion 8
(8, 27090, 70, 68), -- Mage Conjure Water 9
(8, 38697, 70, 68), -- Mage Frostbolt 14
(8, 42925, 72, 68), -- Mage Flamestrike 8
(8, 42859, 78, 69), -- Mage Scorch 11
(8, 42931, 79, 69), -- Mage Cone of Cold 8
(8, 43008, 79, 69), -- Mage Ice Armor 6
(8, 43024, 79, 69), -- Mage Mage Armor 6
(8, 42891, 77, 70), -- Mage Pyroblast 12
(8, 42917, 75, 70), -- Mage Frost Nova 6
(8, 42945, 80, 70), -- Mage Blast Wave 9
(8, 42950, 80, 70), -- Mage Dragon's Breath 6
(8, 43002, 80, 70), -- Mage Arcane Brilliance 3
(8, 43012, 79, 70), -- Mage Frost Ward 7
(8, 43039, 80, 70), -- Mage Ice Barrier 8
(8, 44781, 80, 70), -- Mage Arcane Barrage 3
(8, 55360, 80, 70), -- Mage Living Bomb 3
(8, 42843, 75, 71), -- Mage Arcane Missiles 12
(8, 42872, 74, 71), -- Mage Fire Blast 10
(8, 43010, 78, 71), -- Mage Fire Ward 7
(8, 43017, 77, 71), -- Mage Amplify Magic 7
(8, 43020, 79, 72), -- Mage Mana Shield 9
(8, 42841, 75, 73), -- Mage Frostbolt 15
(8, 42940, 80, 73), -- Mage Blizzard 9
(8, 42920, 76, 74), -- Mage Arcane Explosion 9
(8, 42846, 79, 75), -- Mage Arcane Missiles 13
(8, 42926, 79, 75), -- Mage Flamestrike 9
(8, 43015, 76, 75), -- Mage Dampen Magic 7
(8, 42842, 79, 77), -- Mage Frostbolt 16
(8, 42873, 80, 77), -- Mage Fire Blast 11
(8, 42921, 80, 78), -- Mage Arcane Explosion 10
(9, 172, 4, 2), -- Warlock Corruption 1
(9, 348, 3, 2), -- Warlock Immolate 1
(9, 702, 4, 2), -- Warlock Curse of Weakness 1
(9, 695, 6, 3), -- Warlock Shadow Bolt 2
(9, 1454, 6, 3), -- Warlock Life Tap 1
(9, 980, 8, 4), -- Warlock Curse of Agony 1
(9, 5782, 8, 4), -- Warlock Fear 1
(9, 696, 10, 5), -- Warlock Demon Skin 2
(9, 707, 10, 5), -- Warlock Immolate 2
(9, 1120, 10, 5), -- Warlock Drain Soul 1
(9, 6201, 10, 5), -- Warlock Create Healthstone 1
(9, 705, 12, 11), -- Warlock Shadow Bolt 3
(9, 755, 12, 11), -- Warlock Health Funnel 1
(9, 1108, 12, 11), -- Warlock Curse of Weakness 2
(9, 689, 14, 12), -- Warlock Drain Life 1
(9, 693, 18, 12), -- Warlock Create Soulstone 1
(9, 1014, 18, 12), -- Warlock Curse of Agony 2
(9, 1455, 16, 12), -- Warlock Life Tap 2
(9, 5676, 18, 12), -- Warlock Searing Pain 1
(9, 5697, 16, 12), -- Warlock Unending Breath
(9, 6222, 14, 12), -- Warlock Corruption 2
(9, 126, 22, 13), -- Warlock Eye of Kilrogg
(9, 698, 20, 13), -- Warlock Ritual of Summoning
(9, 706, 20, 13), -- Warlock Demon Armor 1
(9, 1088, 20, 13), -- Warlock Shadow Bolt 4
(9, 1094, 20, 13), -- Warlock Immolate 3
(9, 1710, 20, 13), -- Warlock Summon Felsteed
(9, 3698, 20, 13), -- Warlock Health Funnel 2
(9, 5740, 20, 13), -- Warlock Rain of Fire 1
(9, 132, 26, 14), -- Warlock Detect Invisibility
(9, 1714, 26, 14), -- Warlock Curse of Tongues 1
(9, 5138, 24, 14), -- Warlock Drain Mana
(9, 5500, 24, 14), -- Warlock Sense Demons
(9, 710, 28, 15), -- Warlock Banish 1
(9, 1098, 30, 15), -- Warlock Enslave Demon 1
(9, 1949, 30, 15), -- Warlock Hellfire 1
(9, 6366, 28, 15), -- Warlock Create Firestone 1
(9, 1490, 32, 16), -- Warlock Curse of the Elements 1
(9, 6229, 32, 16), -- Warlock Shadow Ward 1
(9, 2362, 36, 17), -- Warlock Create Spellstone 1
(9, 5484, 40, 17), -- Warlock Howl of Terror 1
(9, 6202, 22, 17), -- Warlock Create Healthstone 2
(9, 18867, 24, 17), -- Warlock Shadowburn 2
(9, 23161, 40, 17), -- Warlock Dreadsteed
(9, 6353, 48, 18), -- Warlock Soul Fire 1
(9, 6789, 42, 18), -- Warlock Death Coil 1
(9, 8288, 24, 19), -- Warlock Drain Soul 2
(9, 603, 60, 20), -- Warlock Curse of Doom 1
(9, 699, 22, 20), -- Warlock Drain Life 2
(9, 6205, 22, 20), -- Warlock Curse of Weakness 3
(9, 17919, 26, 20), -- Warlock Searing Pain 2
(9, 6223, 24, 22), -- Warlock Corruption 3
(9, 1086, 30, 23), -- Warlock Demon Armor 2
(9, 1456, 26, 23), -- Warlock Life Tap 3
(9, 6217, 28, 24), -- Warlock Curse of Agony 3
(9, 20752, 30, 24), -- Warlock Create Soulstone 2
(9, 18868, 32, 25), -- Warlock Shadowburn 3
(9, 17951, 36, 26), -- Warlock Create Firestone 2
(9, 3699, 28, 27), -- Warlock Health Funnel 3
(9, 6219, 34, 27), -- Warlock Rain of Fire 2
(9, 709, 30, 28), -- Warlock Drain Life 3
(9, 6213, 32, 28), -- Warlock Fear 2
(9, 17920, 34, 28), -- Warlock Searing Pain 3
(9, 2941, 30, 29), -- Warlock Immolate 4
(9, 5699, 34, 29), -- Warlock Create Healthstone 3
(9, 7646, 32, 30), -- Warlock Curse of Weakness 4
(9, 7648, 34, 32), -- Warlock Corruption 4
(9, 11683, 42, 32), -- Warlock Hellfire 2
(9, 11739, 42, 32), -- Warlock Shadow Ward 2
(9, 8289, 38, 33), -- Warlock Drain Soul 3
(9, 11687, 36, 33), -- Warlock Life Tap 4
(9, 11733, 40, 33), -- Warlock Demon Armor 3
(9, 18869, 40, 33), -- Warlock Shadowburn 4
(9, 11711, 38, 34), -- Warlock Curse of Agony 4
(9, 11725, 44, 34), -- Warlock Enslave Demon 2
(9, 20755, 40, 34), -- Warlock Create Soulstone 3
(9, 3700, 36, 35), -- Warlock Health Funnel 4
(9, 7651, 38, 36), -- Warlock Drain Life 4
(9, 11721, 46, 36), -- Warlock Curse of the Elements 2
(9, 17921, 42, 36), -- Warlock Searing Pain 4
(9, 17952, 46, 36), -- Warlock Create Firestone 3
(9, 17727, 48, 38), -- Warlock Create Spellstone 2
(9, 18647, 48, 38), -- Warlock Banish 2
(9, 11665, 40, 39), -- Warlock Immolate 5
(9, 11677, 46, 39), -- Warlock Rain of Fire 3
(9, 11707, 42, 40), -- Warlock Curse of Weakness 5
(9, 11719, 50, 40), -- Warlock Curse of Tongues 2
(9, 17925, 50, 40), -- Warlock Death Coil 2
(9, 18937, 50, 40), -- Warlock Dark Pact 2
(9, 11729, 46, 41), -- Warlock Create Healthstone 4
(9, 18870, 48, 41), -- Warlock Shadowburn 5
(9, 11671, 44, 42), -- Warlock Corruption 5
(9, 11740, 52, 42), -- Warlock Shadow Ward 3
(9, 11688, 46, 43), -- Warlock Life Tap 5
(9, 11693, 44, 43), -- Warlock Health Funnel 5
(9, 11734, 50, 43), -- Warlock Demon Armor 4
(9, 11684, 54, 44), -- Warlock Hellfire 3
(9, 11699, 46, 44), -- Warlock Drain Life 5
(9, 11712, 48, 44), -- Warlock Curse of Agony 5
(9, 17922, 50, 44), -- Warlock Searing Pain 5
(9, 17928, 54, 44), -- Warlock Howl of Terror 2
(9, 20756, 50, 44), -- Warlock Create Soulstone 4
(9, 17924, 56, 46), -- Warlock Soul Fire 2
(9, 17953, 56, 46), -- Warlock Create Firestone 4
(9, 11675, 52, 47), -- Warlock Drain Soul 4
(9, 11726, 58, 48), -- Warlock Enslave Demon 3
(9, 17926, 58, 48), -- Warlock Death Coil 3
(9, 11667, 50, 49), -- Warlock Immolate 6
(9, 18871, 56, 49), -- Warlock Shadowburn 6
(9, 11708, 52, 50), -- Warlock Curse of Weakness 6
(9, 11722, 60, 50), -- Warlock Curse of the Elements 3
(9, 17728, 60, 50), -- Warlock Create Spellstone 3
(9, 18938, 60, 50), -- Warlock Dark Pact 3
(9, 28610, 60, 50), -- Warlock Shadow Ward 4
(9, 30404, 60, 50), -- Warlock Unstable Affliction 2
(9, 30413, 60, 50), -- Warlock Shadowfury 2
(9, 11678, 58, 51), -- Warlock Rain of Fire 4
(9, 11694, 52, 51), -- Warlock Health Funnel 6
(9, 6215, 56, 52), -- Warlock Fear 3
(9, 11672, 54, 52), -- Warlock Corruption 6
(9, 11700, 54, 52), -- Warlock Drain Life 6
(9, 17923, 58, 52), -- Warlock Searing Pain 6
(9, 11689, 56, 53), -- Warlock Life Tap 6
(9, 11730, 58, 53), -- Warlock Create Healthstone 5
(9, 11735, 60, 53), -- Warlock Demon Armor 5
(9, 11713, 58, 54), -- Warlock Curse of Agony 6
(9, 20757, 60, 54), -- Warlock Create Soulstone 5
(9, 27211, 64, 54), -- Warlock Soul Fire 3
(9, 27250, 66, 56), -- Warlock Create Firestone 5
(9, 27263, 63, 56), -- Warlock Shadowburn 7
(9, 28172, 66, 56), -- Warlock Create Spellstone 4
(9, 25311, 60, 58), -- Warlock Corruption 7
(9, 27213, 68, 58), -- Warlock Hellfire 4
(9, 27223, 68, 58), -- Warlock Death Coil 4
(9, 11668, 60, 59), -- Warlock Immolate 7
(9, 11695, 60, 59), -- Warlock Health Funnel 7
(9, 25309, 60, 59), -- Warlock Immolate 8
(9, 27210, 65, 59), -- Warlock Searing Pain 7
(9, 27224, 61, 59), -- Warlock Curse of Weakness 7
(9, 27228, 69, 59), -- Warlock Curse of the Elements 4
(9, 27219, 62, 60), -- Warlock Drain Life 7
(9, 27265, 70, 60), -- Warlock Dark Pact 4
(9, 30405, 70, 60), -- Warlock Unstable Affliction 3
(9, 30414, 70, 60), -- Warlock Shadowfury 3
(9, 30545, 70, 60), -- Warlock Soul Fire 4
(9, 30910, 70, 60), -- Warlock Curse of Doom 2
(9, 59161, 70, 60), -- Warlock Haunt 2
(9, 59170, 70, 60), -- Warlock Chaos Bolt 2
(9, 27212, 69, 62), -- Warlock Rain of Fire 5
(9, 27217, 67, 62), -- Warlock Drain Soul 5
(9, 47886, 72, 62), -- Warlock Create Spellstone 5
(9, 47890, 72, 62), -- Warlock Shadow Ward 5
(9, 61191, 72, 62), -- Warlock Enslave Demon 4
(9, 27216, 65, 63), -- Warlock Corruption 8
(9, 27218, 67, 63), -- Warlock Curse of Agony 7
(9, 27230, 68, 63), -- Warlock Create Healthstone 6
(9, 27260, 70, 63), -- Warlock Demon Armor 6
(9, 30546, 70, 63), -- Warlock Shadowburn 8
(9, 47859, 73, 63), -- Warlock Death Coil 5
(9, 27238, 70, 64), -- Warlock Create Soulstone 6
(9, 30459, 70, 64), -- Warlock Searing Pain 8
(9, 60219, 74, 64), -- Warlock Create Firestone 6
(9, 27222, 68, 65), -- Warlock Life Tap 7
(9, 47819, 72, 65), -- Warlock Rain of Fire 6
(9, 47824, 75, 65), -- Warlock Soul Fire 5
(9, 47841, 75, 65), -- Warlock Unstable Affliction 4
(9, 47846, 75, 65), -- Warlock Shadowfury 4
(9, 59163, 75, 65), -- Warlock Haunt 3
(9, 59171, 75, 65), -- Warlock Chaos Bolt 3
(9, 27259, 67, 66), -- Warlock Health Funnel 8
(9, 27220, 69, 67), -- Warlock Drain Life 8
(9, 30909, 69, 67), -- Warlock Curse of Weakness 8
(9, 27215, 69, 68), -- Warlock Immolate 9
(9, 47814, 74, 68), -- Warlock Searing Pain 9
(9, 47823, 78, 68), -- Warlock Hellfire 5
(9, 47826, 75, 68), -- Warlock Shadowburn 9
(9, 47860, 78, 68), -- Warlock Death Coil 6
(9, 47865, 78, 68), -- Warlock Curse of the Elements 5
(9, 47871, 73, 68), -- Warlock Create Healthstone 7
(9, 47888, 78, 68), -- Warlock Create Spellstone 6
(9, 47891, 78, 68), -- Warlock Shadow Ward 6
(9, 47793, 76, 69), -- Warlock Demon Armor 7
(9, 47812, 71, 69), -- Warlock Corruption 9
(9, 47863, 73, 69), -- Warlock Curse of Agony 8
(9, 50511, 71, 69), -- Warlock Curse of Weakness 9
(9, 47825, 80, 70), -- Warlock Soul Fire 6
(9, 47843, 80, 70), -- Warlock Unstable Affliction 5
(9, 47847, 80, 70), -- Warlock Shadowfury 5
(9, 47867, 80, 70), -- Warlock Curse of Doom 3
(9, 47884, 76, 70), -- Warlock Create Soulstone 7
(9, 59092, 80, 70), -- Warlock Dark Pact 5
(9, 59164, 80, 70), -- Warlock Haunt 4
(9, 59172, 80, 70), -- Warlock Chaos Bolt 4
(9, 60220, 80, 70), -- Warlock Create Firestone 7
(9, 47820, 79, 72), -- Warlock Rain of Fire 7
(9, 47855, 77, 72), -- Warlock Drain Soul 6
(9, 47815, 79, 73), -- Warlock Searing Pain 10
(9, 47827, 80, 73), -- Warlock Shadowburn 10
(9, 47889, 80, 73), -- Warlock Demon Armor 8
(9, 47810, 75, 74), -- Warlock Immolate 10
(9, 47878, 79, 74), -- Warlock Create Healthstone 8
(9, 47813, 77, 75), -- Warlock Corruption 10
(9, 47856, 76, 75), -- Warlock Health Funnel 9
(9, 47864, 79, 75), -- Warlock Curse of Agony 9
(9, 47857, 78, 76), -- Warlock Drain Life 9
(9, 57946, 80, 77), -- Warlock Life Tap 8
(9, 47811, 80, 79), -- Warlock Immolate 11
(11, 774, 4, 2), -- Druid Rejuvenation 1
(11, 8921, 4, 2), -- Druid Moonfire 1
(11, 467, 6, 3), -- Druid Thorns 1
(11, 5177, 6, 3), -- Druid Wrath 2
(11, 339, 8, 4), -- Druid Entangling Roots 1
(11, 5186, 8, 4), -- Druid Healing Touch 2
(11, 99, 10, 5), -- Druid Demoralizing Roar 1
(11, 1058, 10, 5), -- Druid Rejuvenation 2
(11, 5232, 10, 5), -- Druid Mark of the Wild 2
(11, 8924, 10, 5), -- Druid Moonfire 2
(11, 16689, 10, 5), -- Druid Nature's Grasp 1
(11, 5229, 12, 11), -- Druid Enrage
(11, 8936, 12, 11), -- Druid Regrowth 1
(11, 50769, 12, 11), -- Druid Revive 1
(11, 770, 18, 12), -- Druid Faerie Fire
(11, 779, 16, 12), -- Druid Swipe (Bear) 1
(11, 782, 14, 12), -- Druid Thorns 2
(11, 783, 16, 12), -- Druid Travel Form
(11, 1062, 18, 12), -- Druid Entangling Roots 2
(11, 1066, 16, 12), -- Druid Aquatic Form
(11, 1430, 16, 12), -- Druid Rejuvenation 3
(11, 2637, 18, 12), -- Druid Hibernate 1
(11, 5178, 14, 12), -- Druid Wrath 3
(11, 5187, 14, 12), -- Druid Healing Touch 3
(11, 5211, 14, 12), -- Druid Bash 1
(11, 6808, 18, 12), -- Druid Maul 2
(11, 8925, 16, 12), -- Druid Moonfire 3
(11, 8938, 18, 12), -- Druid Regrowth 2
(11, 16810, 18, 12), -- Druid Nature's Grasp 2
(11, 16857, 18, 12), -- Druid Faerie Fire (Feral)
(11, 768, 20, 13), -- Druid Cat Form
(11, 1079, 20, 13), -- Druid Rip 1
(11, 1082, 20, 13), -- Druid Claw 1
(11, 1735, 20, 13), -- Druid Demoralizing Roar 2
(11, 2908, 22, 13), -- Druid Soothe Animal 1
(11, 2912, 20, 13), -- Druid Starfire 1
(11, 5188, 20, 13), -- Druid Healing Touch 4
(11, 5215, 20, 13), -- Druid Prowl
(11, 5221, 22, 13), -- Druid Shred 1
(11, 6756, 20, 13), -- Druid Mark of the Wild 3
(11, 20484, 20, 13), -- Druid Rebirth 1
(11, 1822, 24, 14), -- Druid Rake 1
(11, 1850, 26, 14), -- Druid Dash 1
(11, 2782, 24, 14), -- Druid Remove Curse
(11, 2893, 26, 14), -- Druid Abolish Poison
(11, 5217, 24, 14), -- Druid Tiger's Fury 1
(11, 740, 30, 15), -- Druid Tranquility 1
(11, 5209, 28, 15), -- Druid Challenging Roar
(11, 8998, 28, 15), -- Druid Cower 1
(11, 5225, 32, 16), -- Druid Track Humanoids
(11, 6785, 32, 16), -- Druid Ravage 1
(11, 22568, 32, 16), -- Druid Ferocious Bite 1
(11, 9005, 36, 17), -- Druid Pounce 1
(11, 16914, 40, 17), -- Druid Hurricane 1
(11, 20719, 40, 17), -- Druid Feline Grace
(11, 22842, 36, 17), -- Druid Frenzied Regeneration
(11, 29166, 40, 17), -- Druid Innervate
(11, 62600, 40, 17), -- Druid Savage Defense
(11, 22812, 44, 18), -- Druid Barkskin
(11, 8949, 26, 19), -- Druid Starfire 2
(11, 21849, 50, 19), -- Druid Gift of the Wild 1
(11, 780, 24, 20), -- Druid Swipe (Bear) 2
(11, 2090, 22, 20), -- Druid Rejuvenation 4
(11, 8926, 22, 20), -- Druid Moonfire 4
(11, 33950, 60, 20), -- Druid Flight Form
(11, 1075, 24, 21), -- Druid Thorns 3
(11, 3029, 28, 21), -- Druid Claw 2
(11, 6800, 30, 21), -- Druid Shred 2
(11, 6809, 26, 21), -- Druid Maul 3
(11, 9492, 28, 21), -- Druid Rip 2
(11, 8939, 24, 23), -- Druid Regrowth 3
(11, 20739, 30, 23), -- Druid Rebirth 2
(11, 24974, 30, 23), -- Druid Insect Swarm 2
(11, 50768, 24, 23), -- Druid Revive 2
(11, 1823, 34, 24), -- Druid Rake 2
(11, 5195, 28, 24), -- Druid Entangling Roots 3
(11, 16811, 28, 24), -- Druid Nature's Grasp 3
(11, 2091, 28, 26), -- Druid Rejuvenation 5
(11, 6793, 36, 26), -- Druid Tiger's Fury 2
(11, 8927, 28, 26), -- Druid Moonfire 5
(11, 8950, 34, 27), -- Druid Starfire 3
(11, 9490, 32, 27), -- Druid Demoralizing Roar 3
(11, 6798, 30, 28), -- Druid Bash 2
(11, 8940, 30, 29), -- Druid Regrowth 4
(11, 8955, 38, 29), -- Druid Soothe Animal 2
(11, 8972, 34, 29), -- Druid Maul 4
(11, 8992, 38, 29), -- Druid Shred 3
(11, 9493, 36, 29), -- Druid Rip 3
(11, 769, 34, 30), -- Druid Swipe (Bear) 3
(11, 8918, 40, 30), -- Druid Tranquility 2
(11, 9000, 40, 30), -- Druid Cower 2
(11, 22827, 40, 30), -- Druid Ferocious Bite 2
(11, 5201, 38, 31), -- Druid Claw 3
(11, 8914, 34, 31), -- Druid Thorns 4
(11, 3627, 34, 32), -- Druid Rejuvenation 6
(11, 6787, 42, 32), -- Druid Ravage 2
(11, 8928, 34, 32), -- Druid Moonfire 6
(11, 18657, 38, 32), -- Druid Hibernate 2
(11, 20742, 40, 33), -- Druid Rebirth 3
(11, 24975, 40, 33), -- Druid Insect Swarm 3
(11, 1824, 44, 34), -- Druid Rake 3
(11, 5196, 38, 34), -- Druid Entangling Roots 4
(11, 16812, 38, 34), -- Druid Nature's Grasp 4
(11, 8941, 36, 35), -- Druid Regrowth 5
(11, 8951, 42, 35), -- Druid Starfire 4
(11, 9634, 40, 35), -- Druid Dire Bear Form 2
(11, 50767, 36, 35), -- Druid Revive 3
(11, 9821, 46, 36), -- Druid Dash 2
(11, 9823, 46, 36), -- Druid Pounce 2
(11, 9745, 42, 37), -- Druid Maul 5
(11, 9747, 42, 37), -- Druid Demoralizing Roar 4
(11, 9752, 44, 37), -- Druid Rip 4
(11, 9829, 46, 37), -- Druid Shred 4
(11, 8910, 40, 38), -- Druid Rejuvenation 7
(11, 8929, 40, 38), -- Druid Moonfire 7
(11, 9845, 48, 38), -- Druid Tiger's Fury 3
(11, 22828, 48, 38), -- Druid Ferocious Bite 3
(11, 9754, 44, 40), -- Druid Swipe (Bear) 4
(11, 9862, 50, 40), -- Druid Tranquility 3
(11, 9866, 50, 40), -- Druid Ravage 3
(11, 17401, 50, 40), -- Druid Hurricane 2
(11, 9750, 42, 41), -- Druid Regrowth 6
(11, 9756, 44, 41), -- Druid Thorns 5
(11, 9849, 48, 41), -- Druid Claw 4
(11, 9892, 52, 42), -- Druid Cower 3
(11, 9875, 50, 43), -- Druid Starfire 5
(11, 20747, 50, 43), -- Druid Rebirth 4
(11, 24976, 50, 43), -- Druid Insect Swarm 4
(11, 8983, 46, 44), -- Druid Bash 3
(11, 9833, 46, 44), -- Druid Moonfire 8
(11, 9839, 46, 44), -- Druid Rejuvenation 8
(11, 9852, 48, 44), -- Druid Entangling Roots 5
(11, 9904, 54, 44), -- Druid Rake 4
(11, 16813, 48, 44), -- Druid Nature's Grasp 5
(11, 9830, 54, 45), -- Druid Shred 5
(11, 9880, 50, 45), -- Druid Maul 6
(11, 9894, 52, 45), -- Druid Rip 5
(11, 9901, 54, 45), -- Druid Soothe Animal 3
(11, 9827, 56, 46), -- Druid Pounce 3
(11, 22829, 56, 46), -- Druid Ferocious Bite 4
(11, 9856, 48, 47), -- Druid Regrowth 7
(11, 9898, 52, 47), -- Druid Demoralizing Roar 5
(11, 50766, 48, 47), -- Druid Revive 4
(11, 9867, 58, 48), -- Druid Ravage 4
(11, 33982, 58, 48), -- Druid Mangle (Cat) 2
(11, 33986, 58, 48), -- Druid Mangle (Bear) 2
(11, 9834, 52, 50), -- Druid Moonfire 9
(11, 9840, 52, 50), -- Druid Rejuvenation 9
(11, 9846, 60, 50), -- Druid Tiger's Fury 4
(11, 9863, 60, 50), -- Druid Tranquility 4
(11, 9908, 54, 50), -- Druid Swipe (Bear) 5
(11, 17402, 60, 50), -- Druid Hurricane 3
(11, 21850, 60, 50), -- Druid Gift of the Wild 2
(11, 31018, 60, 50), -- Druid Ferocious Bite 5
(11, 31709, 60, 50), -- Druid Cower 4
(11, 53223, 60, 50), -- Druid Typhoon 2
(11, 9850, 58, 51), -- Druid Claw 5
(11, 9876, 58, 51), -- Druid Starfire 6
(11, 9910, 54, 51), -- Druid Thorns 6
(11, 18658, 58, 52), -- Druid Hibernate 3
(11, 27001, 61, 52), -- Druid Shred 6
(11, 9857, 54, 53), -- Druid Regrowth 8
(11, 9881, 58, 53), -- Druid Maul 7
(11, 9896, 60, 53), -- Druid Rip 6
(11, 20748, 60, 53), -- Druid Rebirth 5
(11, 24248, 63, 53), -- Druid Ferocious Bite 6
(11, 24977, 60, 53), -- Druid Insect Swarm 5
(11, 25298, 60, 53), -- Druid Starfire 7
(11, 9853, 58, 54), -- Druid Entangling Roots 6
(11, 17329, 58, 54), -- Druid Nature's Grasp 6
(11, 27003, 64, 54), -- Druid Rake 5
(11, 33357, 65, 55), -- Druid Dash 3
(11, 9835, 58, 56), -- Druid Moonfire 10
(11, 9841, 58, 56), -- Druid Rejuvenation 10
(11, 27005, 66, 56), -- Druid Ravage 5
(11, 27006, 66, 56), -- Druid Pounce 4
(11, 26998, 62, 57), -- Druid Demoralizing Roar 6
(11, 25299, 60, 58), -- Druid Rejuvenation 11
(11, 33983, 68, 58), -- Druid Mangle (Cat) 3
(11, 33987, 68, 58), -- Druid Mangle (Bear) 3
(11, 9858, 60, 59), -- Druid Regrowth 9
(11, 27004, 69, 59), -- Druid Cower 5
(11, 50765, 60, 59), -- Druid Revive 5
(11, 26983, 70, 60), -- Druid Tranquility 5
(11, 26986, 67, 60), -- Druid Starfire 8
(11, 26991, 70, 60), -- Druid Gift of the Wild 3
(11, 26997, 64, 60), -- Druid Swipe (Bear) 6
(11, 27000, 67, 60), -- Druid Claw 6
(11, 27008, 67, 60), -- Druid Rip 7
(11, 27012, 70, 60), -- Druid Hurricane 4
(11, 53199, 70, 60), -- Druid Starfall 2
(11, 53225, 70, 60), -- Druid Typhoon 3
(11, 53248, 70, 60), -- Druid Wild Growth 2
(11, 26981, 63, 61), -- Druid Rejuvenation 12
(11, 26987, 63, 61), -- Druid Moonfire 11
(11, 26992, 64, 61), -- Druid Thorns 7
(11, 26995, 70, 61), -- Druid Soothe Animal 4
(11, 27002, 70, 61), -- Druid Shred 7
(11, 40120, 71, 61), -- Druid Swift Flight Form 2
(11, 50212, 71, 61), -- Druid Tiger's Fury 5
(11, 26994, 69, 62), -- Druid Rebirth 6
(11, 26996, 67, 62), -- Druid Maul 8
(11, 48573, 72, 62), -- Druid Rake 6
(11, 48576, 72, 62), -- Druid Ferocious Bite 7
(11, 27013, 70, 63), -- Druid Insect Swarm 6
(11, 48578, 73, 63), -- Druid Ravage 6
(11, 26980, 65, 64), -- Druid Regrowth 10
(11, 26989, 68, 64), -- Druid Entangling Roots 7
(11, 27009, 68, 64), -- Druid Nature's Grasp 7
(11, 49799, 71, 64), -- Druid Rip 8
(11, 48446, 75, 65), -- Druid Tranquility 6
(11, 48464, 72, 65), -- Druid Starfire 9
(11, 48563, 75, 65), -- Druid Mangle (Bear) 4
(11, 48565, 75, 65), -- Druid Mangle (Cat) 4
(11, 53200, 75, 65), -- Druid Starfall 3
(11, 53226, 75, 65), -- Druid Typhoon 4
(11, 53249, 75, 65), -- Druid Wild Growth 3
(11, 48559, 71, 66), -- Druid Demoralizing Roar 7
(11, 48569, 73, 66), -- Druid Claw 7
(11, 48571, 75, 66), -- Druid Shred 8
(11, 48575, 76, 66), -- Druid Cower 6
(11, 26982, 69, 67), -- Druid Rejuvenation 13
(11, 49803, 77, 67), -- Druid Pounce 5
(11, 26988, 70, 68), -- Druid Moonfire 12
(11, 48479, 73, 68), -- Druid Maul 9
(11, 48561, 72, 68), -- Druid Swipe (Bear) 7
(11, 48574, 78, 68), -- Druid Rake 7
(11, 48577, 78, 68), -- Druid Ferocious Bite 8
(11, 50764, 69, 68), -- Druid Revive 6
(11, 48579, 79, 69), -- Druid Ravage 7
(11, 50213, 79, 69), -- Druid Tiger's Fury 6
(11, 48442, 71, 70), -- Druid Regrowth 11
(11, 48447, 80, 70), -- Druid Tranquility 7
(11, 48467, 80, 70), -- Druid Hurricane 5
(11, 48470, 80, 70), -- Druid Gift of the Wild 4
(11, 48564, 80, 70), -- Druid Mangle (Bear) 5
(11, 48566, 80, 70), -- Druid Mangle (Cat) 5
(11, 53201, 80, 70), -- Druid Starfall 4
(11, 53251, 80, 70), -- Druid Wild Growth 4
(11, 61384, 80, 70), -- Druid Typhoon 5
(11, 48465, 78, 71), -- Druid Starfire 10
(11, 48572, 80, 71), -- Druid Shred 9
(11, 53307, 74, 71), -- Druid Thorns 8
(11, 48477, 79, 72), -- Druid Rebirth 7
(11, 48560, 77, 72), -- Druid Demoralizing Roar 8
(11, 48570, 79, 72), -- Druid Claw 8
(11, 48440, 75, 73), -- Druid Rejuvenation 14
(11, 48462, 75, 73), -- Druid Moonfire 13
(11, 48468, 80, 73), -- Druid Insect Swarm 7
(11, 48562, 77, 73), -- Druid Swipe (Bear) 8
(11, 49800, 80, 73), -- Druid Rip 9
(11, 48480, 79, 74), -- Druid Maul 10
(11, 53308, 78, 74), -- Druid Entangling Roots 8
(11, 53312, 78, 74), -- Druid Nature's Grasp 8
(11, 48443, 77, 76), -- Druid Regrowth 12
(11, 48441, 80, 78), -- Druid Rejuvenation 15
(11, 48463, 80, 78), -- Druid Moonfire 14
(11, 50763, 80, 79); -- Druid Revive 7
UPDATE `trainer_spell` ts
JOIN `trainer` t ON t.`Id` = ts.`TrainerId` AND t.`Type` = 0
JOIN `tmp_temucraft_early_spells` e ON e.`Class` = t.`Requirement` AND e.`SpellId` = ts.`SpellId`
SET ts.`ReqLevel` = e.`NewLevel`
WHERE ts.`ReqLevel` = e.`StockLevel`;
DROP TEMPORARY TABLE `tmp_temucraft_early_spells`;

-- 2) Spells only quests taught are also sold at the main class trainer, from the new level (rows marked VerifiedBuild
--    -1812). The quests still teach them; learning one at the trainer marks its quests done (TemucraftEarlySpells.cpp).
INSERT IGNORE INTO `trainer_spell` (`TrainerId`, `SpellId`, `MoneyCost`, `ReqSkillLine`, `ReqSkillRank`, `ReqAbility1`, `ReqAbility2`, `ReqAbility3`, `ReqLevel`, `VerifiedBuild`)
SELECT DISTINCT ts.`TrainerId`, 71, 600, 0, 0, 0, 0, 0, 5, -1812 FROM `trainer_spell` ts JOIN `trainer` t ON t.`Id` = ts.`TrainerId` AND t.`Type` = 0 AND t.`Requirement` = 1 WHERE ts.`SpellId` = 284 AND ts.`VerifiedBuild` <> -1812; -- Warrior Defensive Stance
INSERT IGNORE INTO `trainer_spell` (`TrainerId`, `SpellId`, `MoneyCost`, `ReqSkillLine`, `ReqSkillRank`, `ReqAbility1`, `ReqAbility2`, `ReqAbility3`, `ReqLevel`, `VerifiedBuild`)
SELECT DISTINCT ts.`TrainerId`, 355, 600, 0, 0, 0, 0, 0, 5, -1812 FROM `trainer_spell` ts JOIN `trainer` t ON t.`Id` = ts.`TrainerId` AND t.`Type` = 0 AND t.`Requirement` = 1 WHERE ts.`SpellId` = 284 AND ts.`VerifiedBuild` <> -1812; -- Warrior Taunt
INSERT IGNORE INTO `trainer_spell` (`TrainerId`, `SpellId`, `MoneyCost`, `ReqSkillLine`, `ReqSkillRank`, `ReqAbility1`, `ReqAbility2`, `ReqAbility3`, `ReqLevel`, `VerifiedBuild`)
SELECT DISTINCT ts.`TrainerId`, 2458, 8000, 0, 0, 0, 0, 0, 15, -1812 FROM `trainer_spell` ts JOIN `trainer` t ON t.`Id` = ts.`TrainerId` AND t.`Type` = 0 AND t.`Requirement` = 1 WHERE ts.`SpellId` = 284 AND ts.`VerifiedBuild` <> -1812; -- Warrior Berserker Stance
INSERT IGNORE INTO `trainer_spell` (`TrainerId`, `SpellId`, `MoneyCost`, `ReqSkillLine`, `ReqSkillRank`, `ReqAbility1`, `ReqAbility2`, `ReqAbility3`, `ReqLevel`, `VerifiedBuild`)
SELECT DISTINCT ts.`TrainerId`, 7386, 600, 0, 0, 0, 0, 0, 5, -1812 FROM `trainer_spell` ts JOIN `trainer` t ON t.`Id` = ts.`TrainerId` AND t.`Type` = 0 AND t.`Requirement` = 1 WHERE ts.`SpellId` = 284 AND ts.`VerifiedBuild` <> -1812; -- Warrior Sunder Armor
INSERT IGNORE INTO `trainer_spell` (`TrainerId`, `SpellId`, `MoneyCost`, `ReqSkillLine`, `ReqSkillRank`, `ReqAbility1`, `ReqAbility2`, `ReqAbility3`, `ReqLevel`, `VerifiedBuild`)
SELECT DISTINCT ts.`TrainerId`, 7328, 800, 0, 0, 0, 0, 0, 11, -1812 FROM `trainer_spell` ts JOIN `trainer` t ON t.`Id` = ts.`TrainerId` AND t.`Type` = 0 AND t.`Requirement` = 2 WHERE ts.`SpellId` = 633 AND ts.`VerifiedBuild` <> -1812; -- Paladin Redemption
INSERT IGNORE INTO `trainer_spell` (`TrainerId`, `SpellId`, `MoneyCost`, `ReqSkillLine`, `ReqSkillRank`, `ReqAbility1`, `ReqAbility2`, `ReqAbility3`, `ReqLevel`, `VerifiedBuild`)
SELECT DISTINCT ts.`TrainerId`, 1515, 600, 0, 0, 0, 0, 0, 5, -1812 FROM `trainer_spell` ts JOIN `trainer` t ON t.`Id` = ts.`TrainerId` AND t.`Type` = 0 AND t.`Requirement` = 3 WHERE ts.`SpellId` = 136 AND ts.`VerifiedBuild` <> -1812; -- Hunter Tame Beast
INSERT IGNORE INTO `trainer_spell` (`TrainerId`, `SpellId`, `MoneyCost`, `ReqSkillLine`, `ReqSkillRank`, `ReqAbility1`, `ReqAbility2`, `ReqAbility3`, `ReqLevel`, `VerifiedBuild`)
SELECT DISTINCT ts.`TrainerId`, 28272, 42000, 0, 0, 0, 0, 0, 20, -1812 FROM `trainer_spell` ts JOIN `trainer` t ON t.`Id` = ts.`TrainerId` AND t.`Type` = 0 AND t.`Requirement` = 8 WHERE ts.`SpellId` = 10 AND ts.`VerifiedBuild` <> -1812; -- Mage Polymorph
INSERT IGNORE INTO `trainer_spell` (`TrainerId`, `SpellId`, `MoneyCost`, `ReqSkillLine`, `ReqSkillRank`, `ReqAbility1`, `ReqAbility2`, `ReqAbility3`, `ReqLevel`, `VerifiedBuild`)
SELECT DISTINCT ts.`TrainerId`, 691, 8000, 0, 0, 0, 0, 0, 15, -1812 FROM `trainer_spell` ts JOIN `trainer` t ON t.`Id` = ts.`TrainerId` AND t.`Type` = 0 AND t.`Requirement` = 9 WHERE ts.`SpellId` = 126 AND ts.`VerifiedBuild` <> -1812; -- Warlock Summon Felhunter
INSERT IGNORE INTO `trainer_spell` (`TrainerId`, `SpellId`, `MoneyCost`, `ReqSkillLine`, `ReqSkillRank`, `ReqAbility1`, `ReqAbility2`, `ReqAbility3`, `ReqLevel`, `VerifiedBuild`)
SELECT DISTINCT ts.`TrainerId`, 697, 600, 0, 0, 0, 0, 0, 5, -1812 FROM `trainer_spell` ts JOIN `trainer` t ON t.`Id` = ts.`TrainerId` AND t.`Type` = 0 AND t.`Requirement` = 9 WHERE ts.`SpellId` = 126 AND ts.`VerifiedBuild` <> -1812; -- Warlock Summon Voidwalker
INSERT IGNORE INTO `trainer_spell` (`TrainerId`, `SpellId`, `MoneyCost`, `ReqSkillLine`, `ReqSkillRank`, `ReqAbility1`, `ReqAbility2`, `ReqAbility3`, `ReqLevel`, `VerifiedBuild`)
SELECT DISTINCT ts.`TrainerId`, 712, 2200, 0, 0, 0, 0, 0, 13, -1812 FROM `trainer_spell` ts JOIN `trainer` t ON t.`Id` = ts.`TrainerId` AND t.`Type` = 0 AND t.`Requirement` = 9 WHERE ts.`SpellId` = 126 AND ts.`VerifiedBuild` <> -1812; -- Warlock Summon Succubus
INSERT IGNORE INTO `trainer_spell` (`TrainerId`, `SpellId`, `MoneyCost`, `ReqSkillLine`, `ReqSkillRank`, `ReqAbility1`, `ReqAbility2`, `ReqAbility3`, `ReqLevel`, `VerifiedBuild`)
SELECT DISTINCT ts.`TrainerId`, 1122, 28000, 0, 0, 0, 0, 0, 19, -1812 FROM `trainer_spell` ts JOIN `trainer` t ON t.`Id` = ts.`TrainerId` AND t.`Type` = 0 AND t.`Requirement` = 9 WHERE ts.`SpellId` = 126 AND ts.`VerifiedBuild` <> -1812; -- Warlock Inferno
INSERT IGNORE INTO `trainer_spell` (`TrainerId`, `SpellId`, `MoneyCost`, `ReqSkillLine`, `ReqSkillRank`, `ReqAbility1`, `ReqAbility2`, `ReqAbility3`, `ReqLevel`, `VerifiedBuild`)
SELECT DISTINCT ts.`TrainerId`, 18540, 42000, 0, 0, 0, 0, 0, 20, -1812 FROM `trainer_spell` ts JOIN `trainer` t ON t.`Id` = ts.`TrainerId` AND t.`Type` = 0 AND t.`Requirement` = 9 WHERE ts.`SpellId` = 126 AND ts.`VerifiedBuild` <> -1812; -- Warlock Ritual of Doom
INSERT IGNORE INTO `trainer_spell` (`TrainerId`, `SpellId`, `MoneyCost`, `ReqSkillLine`, `ReqSkillRank`, `ReqAbility1`, `ReqAbility2`, `ReqAbility3`, `ReqLevel`, `VerifiedBuild`)
SELECT DISTINCT ts.`TrainerId`, 5487, 600, 0, 0, 0, 0, 0, 5, -1812 FROM `trainer_spell` ts JOIN `trainer` t ON t.`Id` = ts.`TrainerId` AND t.`Type` = 0 AND t.`Requirement` = 11 WHERE ts.`SpellId` = 99 AND ts.`VerifiedBuild` <> -1812; -- Druid Bear Form
INSERT IGNORE INTO `trainer_spell` (`TrainerId`, `SpellId`, `MoneyCost`, `ReqSkillLine`, `ReqSkillRank`, `ReqAbility1`, `ReqAbility2`, `ReqAbility3`, `ReqLevel`, `VerifiedBuild`)
SELECT DISTINCT ts.`TrainerId`, 6795, 600, 0, 0, 0, 0, 0, 5, -1812 FROM `trainer_spell` ts JOIN `trainer` t ON t.`Id` = ts.`TrainerId` AND t.`Type` = 0 AND t.`Requirement` = 11 WHERE ts.`SpellId` = 99 AND ts.`VerifiedBuild` <> -1812; -- Druid Growl
INSERT IGNORE INTO `trainer_spell` (`TrainerId`, `SpellId`, `MoneyCost`, `ReqSkillLine`, `ReqSkillRank`, `ReqAbility1`, `ReqAbility2`, `ReqAbility3`, `ReqLevel`, `VerifiedBuild`)
SELECT DISTINCT ts.`TrainerId`, 6807, 600, 0, 0, 0, 0, 0, 5, -1812 FROM `trainer_spell` ts JOIN `trainer` t ON t.`Id` = ts.`TrainerId` AND t.`Type` = 0 AND t.`Requirement` = 11 WHERE ts.`SpellId` = 99 AND ts.`VerifiedBuild` <> -1812; -- Druid Maul
INSERT IGNORE INTO `trainer_spell` (`TrainerId`, `SpellId`, `MoneyCost`, `ReqSkillLine`, `ReqSkillRank`, `ReqAbility1`, `ReqAbility2`, `ReqAbility3`, `ReqLevel`, `VerifiedBuild`)
SELECT DISTINCT ts.`TrainerId`, 8946, 1200, 0, 0, 0, 0, 0, 12, -1812 FROM `trainer_spell` ts JOIN `trainer` t ON t.`Id` = ts.`TrainerId` AND t.`Type` = 0 AND t.`Requirement` = 11 WHERE ts.`SpellId` = 99 AND ts.`VerifiedBuild` <> -1812; -- Druid Cure Poison

-- 3) Class quests that teach a spell, and the quests before them in the chain, from the new level.
DROP TEMPORARY TABLE IF EXISTS `tmp_temucraft_early_quests`;
CREATE TEMPORARY TABLE `tmp_temucraft_early_quests` (`ID` int unsigned NOT NULL PRIMARY KEY, `StockMin` tinyint unsigned NOT NULL,
  `NewMin` tinyint unsigned NOT NULL, `StockLevel` smallint NOT NULL, `NewLevel` smallint NOT NULL);
INSERT INTO `tmp_temucraft_early_quests` (`ID`, `StockMin`, `NewMin`, `StockLevel`, `NewLevel`) VALUES
(26, 16, 12, -1, -1), -- earlier quest in the chain
(27, 16, 12, -1, -1), -- earlier quest in the chain
(28, 16, 12, -1, -1), -- earlier quest in the chain
(29, 16, 12, -1, -1), -- earlier quest in the chain
(30, 16, 12, -1, -1), -- earlier quest in the chain
(31, 16, 12, -1, -1), -- Druid: Aquatic Form
(63, 20, 13, -1, -1), -- earlier quest in the chain
(96, 20, 13, -1, -1), -- Shaman: Call of Water
(100, 20, 13, -1, -1), -- earlier quest in the chain
(220, 20, 13, -1, -1), -- earlier quest in the chain
(272, 16, 12, -1, -1), -- earlier quest in the chain
(1471, 10, 5, -1, -1), -- Warlock: The Binding
(1472, 20, 13, -1, -1), -- earlier quest in the chain
(1473, 10, 5, -1, -1), -- earlier quest in the chain
(1474, 20, 13, -1, -1), -- Warlock: The Binding
(1476, 20, 13, -1, -1), -- earlier quest in the chain
(1498, 10, 5, -1, -1), -- Warrior: Path of Defense
(1501, 10, 5, -1, -1), -- earlier quest in the chain
(1504, 10, 5, -1, -1), -- Warlock: The Binding
(1505, 10, 5, -1, -1), -- earlier quest in the chain
(1507, 20, 13, -1, -1), -- earlier quest in the chain
(1508, 20, 13, -1, -1), -- earlier quest in the chain
(1509, 20, 13, -1, -1), -- earlier quest in the chain
(1510, 20, 13, -1, -1), -- earlier quest in the chain
(1511, 20, 13, -1, -1), -- earlier quest in the chain
(1512, 20, 13, -1, -1), -- earlier quest in the chain
(1513, 20, 13, -1, -1), -- Warlock: The Binding
(1515, 20, 13, -1, -1), -- earlier quest in the chain
(1516, 4, 2, 4, 2), -- earlier quest in the chain
(1517, 4, 2, 4, 2), -- earlier quest in the chain
(1518, 4, 2, 4, 2), -- Shaman: Call of Earth
(1519, 4, 2, 4, 2), -- earlier quest in the chain
(1520, 4, 2, 4, 2), -- earlier quest in the chain
(1521, 4, 2, 4, 2), -- Shaman: Call of Earth
(1524, 10, 5, -1, -1), -- earlier quest in the chain
(1525, 10, 5, -1, -1), -- earlier quest in the chain
(1526, 10, 5, -1, -1), -- earlier quest in the chain
(1527, 10, 5, -1, -1), -- Shaman: Call of Fire
(1530, 20, 13, -1, -1), -- earlier quest in the chain
(1534, 20, 13, -1, -1), -- earlier quest in the chain
(1535, 20, 13, -1, -1), -- earlier quest in the chain
(1536, 20, 13, -1, -1), -- earlier quest in the chain
(1638, 10, 5, -1, -1), -- earlier quest in the chain
(1639, 10, 5, -1, -1), -- earlier quest in the chain
(1640, 10, 5, -1, -1), -- earlier quest in the chain
(1642, 12, 11, -1, -1), -- earlier quest in the chain
(1643, 12, 11, -1, -1), -- earlier quest in the chain
(1644, 12, 11, -1, -1), -- earlier quest in the chain
(1646, 12, 11, -1, -1), -- earlier quest in the chain
(1647, 12, 11, -1, -1), -- earlier quest in the chain
(1648, 12, 11, -1, -1), -- earlier quest in the chain
(1649, 20, 13, -1, -1), -- earlier quest in the chain
(1650, 20, 13, -1, -1), -- earlier quest in the chain
(1651, 20, 13, -1, -1), -- earlier quest in the chain
(1652, 20, 13, -1, -1), -- Paladin: The Tome of Valor
(1661, 40, 17, -1, -1), -- Paladin: The Tome of Nobility
(1665, 10, 5, -1, -1), -- Warrior: Bartleby's Mug
(1678, 10, 5, -1, -1), -- Warrior: Vejrek
(1679, 10, 5, -1, -1), -- earlier quest in the chain
(1683, 10, 5, -1, -1), -- Warrior: Vorlus Vilehoof
(1684, 10, 5, -1, -1), -- earlier quest in the chain
(1688, 10, 5, -1, -1), -- earlier quest in the chain
(1689, 10, 5, -1, -1), -- Warlock: The Binding
(1716, 20, 13, -1, -1), -- earlier quest in the chain
(1718, 30, 15, -1, -1), -- earlier quest in the chain
(1719, 30, 15, -1, -1), -- Warrior: The Affray
(1738, 20, 13, -1, -1), -- earlier quest in the chain
(1739, 20, 13, -1, -1), -- Warlock: The Binding
(1758, 30, 15, -1, -1), -- earlier quest in the chain
(1778, 12, 11, -1, -1), -- earlier quest in the chain
(1779, 12, 11, -1, -1), -- earlier quest in the chain
(1780, 12, 11, -1, -1), -- earlier quest in the chain
(1781, 12, 11, -1, -1), -- earlier quest in the chain
(1783, 12, 11, -1, -1), -- earlier quest in the chain
(1784, 12, 11, -1, -1), -- earlier quest in the chain
(1785, 12, 11, -1, -1), -- Paladin: The Tome of Divinity
(1786, 12, 11, -1, -1), -- earlier quest in the chain
(1787, 12, 11, -1, -1), -- earlier quest in the chain
(1788, 12, 11, -1, -1), -- Paladin: The Tome of Divinity
(1795, 30, 15, -1, -1), -- Warlock: The Binding
(1798, 30, 15, -1, -1), -- earlier quest in the chain
(1801, 30, 15, -1, -1), -- earlier quest in the chain
(1802, 30, 15, -1, -1), -- earlier quest in the chain
(1803, 30, 15, -1, -1), -- earlier quest in the chain
(1804, 30, 15, -1, -1), -- earlier quest in the chain
(1805, 30, 15, -1, -1), -- earlier quest in the chain
(1818, 10, 5, -1, -1), -- earlier quest in the chain
(1819, 10, 5, -1, -1), -- Warrior: Ulag the Cleaver
(2997, 12, 11, -1, -1), -- earlier quest in the chain
(2998, 12, 11, -1, -1), -- earlier quest in the chain
(2999, 12, 11, -1, -1), -- earlier quest in the chain
(3000, 12, 11, -1, -1), -- earlier quest in the chain
(3681, 12, 11, -1, -1), -- earlier quest in the chain
(4490, 40, 17, -1, -1), -- Warlock: Summon Felsteed
(5061, 16, 12, -1, -1), -- Druid: Aquatic Form
(5921, 10, 5, -1, -1), -- earlier quest in the chain
(5922, 10, 5, -1, -1), -- earlier quest in the chain
(5929, 10, 5, -1, -1), -- earlier quest in the chain
(5930, 10, 5, -1, -1), -- earlier quest in the chain
(5931, 10, 5, -1, -1), -- earlier quest in the chain
(5932, 10, 5, -1, -1), -- earlier quest in the chain
(6001, 10, 5, -1, -1), -- Druid: Body and Heart
(6002, 10, 5, -1, -1), -- Druid: Body and Heart
(6061, 10, 5, -1, -1), -- earlier quest in the chain
(6062, 10, 5, -1, -1), -- earlier quest in the chain
(6063, 10, 5, -1, -1), -- earlier quest in the chain
(6064, 10, 5, -1, -1), -- earlier quest in the chain
(6081, 10, 5, -1, -1), -- Hunter: Training the Beast
(6082, 10, 5, -1, -1), -- Hunter: Taming the Beast
(6083, 10, 5, -1, -1), -- earlier quest in the chain
(6084, 10, 5, -1, -1), -- earlier quest in the chain
(6085, 10, 5, -1, -1), -- Hunter: Taming the Beast
(6086, 10, 5, -1, -1), -- Hunter: Training the Beast
(6087, 10, 5, -1, -1), -- earlier quest in the chain
(6088, 10, 5, -1, -1), -- Hunter: Taming the Beast
(6089, 10, 5, -1, -1), -- Hunter: Training the Beast
(6101, 10, 5, -1, -1), -- earlier quest in the chain
(6102, 10, 5, -1, -1), -- Hunter: Taming the Beast
(6103, 10, 5, -1, -1), -- Hunter: Training the Beast
(6121, 14, 12, -1, -1), -- earlier quest in the chain
(6122, 14, 12, -1, -1), -- earlier quest in the chain
(6123, 14, 12, -1, -1), -- earlier quest in the chain
(6124, 14, 12, -1, -1), -- earlier quest in the chain
(6125, 14, 12, -1, -1), -- Druid: Power over Poison
(6126, 14, 12, -1, -1), -- earlier quest in the chain
(6127, 14, 12, -1, -1), -- earlier quest in the chain
(6128, 14, 12, -1, -1), -- earlier quest in the chain
(6129, 14, 12, -1, -1), -- earlier quest in the chain
(6130, 14, 12, -1, -1), -- Druid: Power over Poison
(7463, 60, 20, -1, -1), -- Mage: Arcane Refreshment
(7562, 60, 20, -1, -1), -- earlier quest in the chain
(7563, 60, 20, -1, -1), -- earlier quest in the chain
(7564, 60, 20, -1, -1), -- earlier quest in the chain
(7581, 60, 20, -1, -1), -- earlier quest in the chain
(7582, 60, 20, -1, -1), -- earlier quest in the chain
(7583, 60, 20, -1, -1), -- Warlock: Suppression
(7601, 50, 19, -1, -1), -- earlier quest in the chain
(7602, 50, 19, -1, -1), -- earlier quest in the chain
(7603, 50, 19, -1, -1), -- Warlock: Kroshius' Infernal Core
(7623, 60, 20, -1, -1), -- earlier quest in the chain
(7624, 60, 20, -1, -1), -- earlier quest in the chain
(7625, 60, 20, -1, -1), -- earlier quest in the chain
(7626, 60, 20, -1, -1), -- earlier quest in the chain
(7627, 60, 20, -1, -1), -- earlier quest in the chain
(7628, 60, 20, -1, -1), -- earlier quest in the chain
(7629, 60, 20, -1, -1), -- earlier quest in the chain
(7630, 60, 20, -1, -1), -- earlier quest in the chain
(7631, 60, 20, -1, -1), -- Warlock: Dreadsteed of Xoroth
(7637, 60, 20, -1, -1), -- earlier quest in the chain
(7638, 60, 20, -1, -1), -- earlier quest in the chain
(7639, 60, 20, -1, -1), -- earlier quest in the chain
(7640, 60, 20, -1, -1), -- earlier quest in the chain
(7641, 60, 20, -1, -1), -- earlier quest in the chain
(7642, 60, 20, -1, -1), -- earlier quest in the chain
(7643, 60, 20, -1, -1), -- earlier quest in the chain
(7644, 60, 20, -1, -1), -- earlier quest in the chain
(7646, 60, 20, -1, -1), -- earlier quest in the chain
(7647, 60, 20, -1, -1), -- Paladin: Judgment and Redemption
(7648, 60, 20, -1, -1), -- earlier quest in the chain
(7670, 60, 20, -1, -1), -- earlier quest in the chain
(9362, 60, 20, 60, 20), -- earlier quest in the chain
(9364, 60, 20, -1, -1), -- Mage: Fragmented Magic
(9449, 4, 2, -1, -1), -- earlier quest in the chain
(9450, 4, 2, -1, -1), -- earlier quest in the chain
(9451, 4, 2, -1, -1), -- Shaman: Call of Earth
(9461, 10, 5, -1, -1), -- earlier quest in the chain
(9464, 10, 5, -1, -1), -- earlier quest in the chain
(9465, 10, 5, -1, -1), -- earlier quest in the chain
(9467, 10, 5, -1, -1), -- earlier quest in the chain
(9468, 10, 5, -1, -1), -- earlier quest in the chain
(9484, 10, 5, -1, -1), -- earlier quest in the chain
(9485, 10, 5, -1, -1), -- Hunter: Taming the Beast
(9486, 10, 5, -1, -1), -- earlier quest in the chain
(9501, 20, 13, -1, -1), -- earlier quest in the chain
(9503, 20, 13, -1, -1), -- earlier quest in the chain
(9504, 20, 13, -1, -1), -- earlier quest in the chain
(9508, 20, 13, -1, -1), -- earlier quest in the chain
(9509, 20, 13, -1, -1), -- Shaman: Call of Water
(9529, 10, 5, -1, -1), -- earlier quest in the chain
(9555, 10, 5, -1, -1), -- Shaman: Call of Fire
(9582, 10, 5, 10, 5), -- Warrior: Strength of One
(9591, 10, 5, -1, -1), -- earlier quest in the chain
(9592, 10, 5, -1, -1), -- earlier quest in the chain
(9593, 10, 5, -1, -1), -- Hunter: Taming the Beast
(9598, 12, 11, -1, -1), -- earlier quest in the chain
(9600, 12, 11, -1, -1), -- Paladin: Redemption
(9619, 10, 5, -1, -1), -- Warlock: The Rune of Summoning
(9673, 10, 5, -1, -1), -- Hunter: Beast Training
(9675, 10, 5, -1, -1), -- Hunter: Beast Training
(9678, 12, 11, -1, -1), -- earlier quest in the chain
(9681, 12, 11, -1, -1), -- earlier quest in the chain
(9684, 12, 11, -1, -1), -- earlier quest in the chain
(9685, 12, 11, -1, -1), -- Paladin: Redeeming the Dead
(9686, 20, 13, -1, -1), -- earlier quest in the chain
(9690, 20, 13, -1, -1), -- earlier quest in the chain
(9691, 20, 13, -1, -1), -- Paladin: Return to Silvermoon
(9712, 40, 17, -1, -1), -- Paladin: The Thalassian Warhorse
(9721, 60, 20, -1, -1), -- earlier quest in the chain
(9722, 60, 20, -1, -1), -- earlier quest in the chain
(9723, 60, 20, -1, -1), -- earlier quest in the chain
(9725, 60, 20, -1, -1), -- earlier quest in the chain
(9735, 60, 20, -1, -1), -- earlier quest in the chain
(9736, 60, 20, -1, -1), -- earlier quest in the chain
(9737, 60, 20, -1, -1), -- Paladin: True Masters of the Light
(10350, 10, 5, 10, 5), -- Warrior: Behomat
(12228, 60, 20, 60, 20); -- Mage: Reacquiring the Magic [PH]
UPDATE `quest_template` q JOIN `tmp_temucraft_early_quests` e ON e.`ID` = q.`ID` SET q.`MinLevel` = e.`NewMin` WHERE q.`MinLevel` = e.`StockMin`;
UPDATE `quest_template` q JOIN `tmp_temucraft_early_quests` e ON e.`ID` = q.`ID` SET q.`QuestLevel` = e.`NewLevel` WHERE q.`QuestLevel` = e.`StockLevel` AND e.`NewLevel` <> e.`StockLevel`;
DROP TEMPORARY TABLE `tmp_temucraft_early_quests`;

-- 4) Spell -> quests that teach it. When a player learns the spell another way (trainer, bots, GM) and has none of
--    these quests in the log or done, TemucraftEarlySpells.cpp marks the ones of their class and race done, with the
--    quests before them in the chain, without rewards, so later quests still unlock (Temucraft.Classes.EarlySpells).
CREATE TABLE IF NOT EXISTS `mod_temucraft_early_spell_quest` (`SpellId` int unsigned NOT NULL, `QuestId` int unsigned NOT NULL,
  PRIMARY KEY (`SpellId`, `QuestId`)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
DELETE FROM `mod_temucraft_early_spell_quest`;
INSERT INTO `mod_temucraft_early_spell_quest` (`SpellId`, `QuestId`) VALUES
(71, 1498), -- Warrior Defensive Stance: Path of Defense
(71, 1665), -- Warrior Defensive Stance: Bartleby's Mug
(71, 1678), -- Warrior Defensive Stance: Vejrek
(71, 1683), -- Warrior Defensive Stance: Vorlus Vilehoof
(71, 1819), -- Warrior Defensive Stance: Ulag the Cleaver
(71, 9582), -- Warrior Defensive Stance: Strength of One
(71, 10350), -- Warrior Defensive Stance: Behomat
(355, 1498), -- Warrior Taunt: Path of Defense
(355, 1665), -- Warrior Taunt: Bartleby's Mug
(355, 1678), -- Warrior Taunt: Vejrek
(355, 1683), -- Warrior Taunt: Vorlus Vilehoof
(355, 1819), -- Warrior Taunt: Ulag the Cleaver
(355, 9582), -- Warrior Taunt: Strength of One
(355, 10350), -- Warrior Taunt: Behomat
(691, 1795), -- Warlock Summon Felhunter: The Binding
(697, 1471), -- Warlock Summon Voidwalker: The Binding
(697, 1504), -- Warlock Summon Voidwalker: The Binding
(697, 1689), -- Warlock Summon Voidwalker: The Binding
(697, 9619), -- Warlock Summon Voidwalker: The Rune of Summoning
(712, 1474), -- Warlock Summon Succubus: The Binding
(712, 1513), -- Warlock Summon Succubus: The Binding
(712, 1739), -- Warlock Summon Succubus: The Binding
(1066, 31), -- Druid Aquatic Form: Aquatic Form
(1066, 5061), -- Druid Aquatic Form: Aquatic Form
(1122, 7603), -- Warlock Inferno: Kroshius' Infernal Core
(1515, 6082), -- Hunter Tame Beast: Taming the Beast
(1515, 6085), -- Hunter Tame Beast: Taming the Beast
(1515, 6088), -- Hunter Tame Beast: Taming the Beast
(1515, 6102), -- Hunter Tame Beast: Taming the Beast
(1515, 9485), -- Hunter Tame Beast: Taming the Beast
(1515, 9593), -- Hunter Tame Beast: Taming the Beast
(2458, 1719), -- Warrior Berserker Stance: The Affray
(5487, 6001), -- Druid Bear Form: Body and Heart
(5487, 6002), -- Druid Bear Form: Body and Heart
(5502, 1652), -- Paladin Sense Undead: The Tome of Valor
(5502, 9691), -- Paladin Sense Undead: Return to Silvermoon
(5784, 4490), -- Warlock Felsteed: Summon Felsteed
(6795, 6001), -- Druid Growl: Body and Heart
(6795, 6002), -- Druid Growl: Body and Heart
(6807, 6001), -- Druid Maul: Body and Heart
(6807, 6002), -- Druid Maul: Body and Heart
(7328, 1785), -- Paladin Redemption: The Tome of Divinity
(7328, 1788), -- Paladin Redemption: The Tome of Divinity
(7328, 9600), -- Paladin Redemption: Redemption
(7328, 9685), -- Paladin Redemption: Redeeming the Dead
(7386, 1498), -- Warrior Sunder Armor: Path of Defense
(7386, 1665), -- Warrior Sunder Armor: Bartleby's Mug
(7386, 1678), -- Warrior Sunder Armor: Vejrek
(7386, 1683), -- Warrior Sunder Armor: Vorlus Vilehoof
(7386, 1819), -- Warrior Sunder Armor: Ulag the Cleaver
(7386, 9582), -- Warrior Sunder Armor: Strength of One
(7386, 10350), -- Warrior Sunder Armor: Behomat
(8946, 6125), -- Druid Cure Poison: Power over Poison
(8946, 6130), -- Druid Cure Poison: Power over Poison
(10140, 7463), -- Mage Conjure Water: Arcane Refreshment
(13819, 1661), -- Paladin Warhorse: The Tome of Nobility
(18540, 7583), -- Warlock Ritual of Doom: Suppression
(20252, 1719), -- Warrior Intercept: The Affray
(23161, 7631), -- Warlock Dreadsteed: Dreadsteed of Xoroth
(23214, 7647), -- Paladin Charger: Judgment and Redemption
(28272, 9364), -- Mage Polymorph: Fragmented Magic
(28272, 12228), -- Mage Polymorph: Reacquiring the Magic [PH]
(34767, 9737), -- Paladin Summon Charger: True Masters of the Light
(34769, 9712); -- Paladin Summon Warhorse: The Thalassian Warhorse

-- 5) Starting area class trainers (the small lists, spells up to level 6) also teach the spells that moved from level
--    7-10 to 5 or lower, at the main list's price and level (copied from it; only while that row is at 5 or lower).
--    Rows marked VerifiedBuild -1812.
INSERT IGNORE INTO `trainer_spell` (`TrainerId`, `SpellId`, `MoneyCost`, `ReqSkillLine`, `ReqSkillRank`, `ReqAbility1`, `ReqAbility2`, `ReqAbility3`, `ReqLevel`, `VerifiedBuild`)
SELECT DISTINCT 2, ts.`SpellId`, ts.`MoneyCost`, ts.`ReqSkillLine`, ts.`ReqSkillRank`, ts.`ReqAbility1`, ts.`ReqAbility2`, ts.`ReqAbility3`, ts.`ReqLevel`, -1812
FROM `trainer_spell` ts JOIN `trainer` t ON t.`Id` = 2 AND t.`Type` = 0 AND t.`Requirement` = 1
WHERE ts.`TrainerId` IN (1) AND ts.`ReqLevel` <= 5 AND ts.`SpellId` IN (284, 1715, 2687, 6546, 71, 355, 7386); -- Warrior: 7 spells
INSERT IGNORE INTO `trainer_spell` (`TrainerId`, `SpellId`, `MoneyCost`, `ReqSkillLine`, `ReqSkillRank`, `ReqAbility1`, `ReqAbility2`, `ReqAbility3`, `ReqLevel`, `VerifiedBuild`)
SELECT DISTINCT 6, ts.`SpellId`, ts.`MoneyCost`, ts.`ReqSkillLine`, ts.`ReqSkillRank`, ts.`ReqAbility1`, ts.`ReqAbility2`, ts.`ReqAbility3`, ts.`ReqLevel`, -1812
FROM `trainer_spell` ts JOIN `trainer` t ON t.`Id` = 6 AND t.`Type` = 0 AND t.`Requirement` = 2
WHERE ts.`TrainerId` IN (3, 4, 5) AND ts.`ReqLevel` <= 5 AND ts.`SpellId` IN (633, 853, 1022, 1152, 3127, 10290); -- Paladin: 6 spells
INSERT IGNORE INTO `trainer_spell` (`TrainerId`, `SpellId`, `MoneyCost`, `ReqSkillLine`, `ReqSkillRank`, `ReqAbility1`, `ReqAbility2`, `ReqAbility3`, `ReqLevel`, `VerifiedBuild`)
SELECT DISTINCT 8, ts.`SpellId`, ts.`MoneyCost`, ts.`ReqSkillLine`, ts.`ReqSkillRank`, ts.`ReqAbility1`, ts.`ReqAbility2`, ts.`ReqAbility3`, ts.`ReqLevel`, -1812
FROM `trainer_spell` ts JOIN `trainer` t ON t.`Id` = 8 AND t.`Type` = 0 AND t.`Requirement` = 3
WHERE ts.`TrainerId` IN (7) AND ts.`ReqLevel` <= 5 AND ts.`SpellId` IN (3127, 5116, 13165, 13549, 14260, 19883, 1515); -- Hunter: 7 spells
INSERT IGNORE INTO `trainer_spell` (`TrainerId`, `SpellId`, `MoneyCost`, `ReqSkillLine`, `ReqSkillRank`, `ReqAbility1`, `ReqAbility2`, `ReqAbility3`, `ReqLevel`, `VerifiedBuild`)
SELECT DISTINCT 10, ts.`SpellId`, ts.`MoneyCost`, ts.`ReqSkillLine`, ts.`ReqSkillRank`, ts.`ReqAbility1`, ts.`ReqAbility2`, ts.`ReqAbility3`, ts.`ReqLevel`, -1812
FROM `trainer_spell` ts JOIN `trainer` t ON t.`Id` = 10 AND t.`Type` = 0 AND t.`Requirement` = 4
WHERE ts.`TrainerId` IN (9) AND ts.`ReqLevel` <= 5 AND ts.`SpellId` IN (674, 2983, 5171, 5277, 6760, 6770); -- Rogue: 6 spells
INSERT IGNORE INTO `trainer_spell` (`TrainerId`, `SpellId`, `MoneyCost`, `ReqSkillLine`, `ReqSkillRank`, `ReqAbility1`, `ReqAbility2`, `ReqAbility3`, `ReqLevel`, `VerifiedBuild`)
SELECT DISTINCT 12, ts.`SpellId`, ts.`MoneyCost`, ts.`ReqSkillLine`, ts.`ReqSkillRank`, ts.`ReqAbility1`, ts.`ReqAbility2`, ts.`ReqAbility3`, ts.`ReqLevel`, -1812
FROM `trainer_spell` ts JOIN `trainer` t ON t.`Id` = 12 AND t.`Type` = 0 AND t.`Requirement` = 5
WHERE ts.`TrainerId` IN (11) AND ts.`ReqLevel` <= 5 AND ts.`SpellId` IN (139, 586, 594, 2006, 2053, 8092); -- Priest: 6 spells
INSERT IGNORE INTO `trainer_spell` (`TrainerId`, `SpellId`, `MoneyCost`, `ReqSkillLine`, `ReqSkillRank`, `ReqAbility1`, `ReqAbility2`, `ReqAbility3`, `ReqLevel`, `VerifiedBuild`)
SELECT DISTINCT 15, ts.`SpellId`, ts.`MoneyCost`, ts.`ReqSkillLine`, ts.`ReqSkillRank`, ts.`ReqAbility1`, ts.`ReqAbility2`, ts.`ReqAbility3`, ts.`ReqLevel`, -1812
FROM `trainer_spell` ts JOIN `trainer` t ON t.`Id` = 15 AND t.`Type` = 0 AND t.`Requirement` = 7
WHERE ts.`TrainerId` IN (14) AND ts.`ReqLevel` <= 5 AND ts.`SpellId` IN (324, 529, 5730, 8018, 8024, 8044, 8050, 8075, 36936); -- Shaman: 9 spells
INSERT IGNORE INTO `trainer_spell` (`TrainerId`, `SpellId`, `MoneyCost`, `ReqSkillLine`, `ReqSkillRank`, `ReqAbility1`, `ReqAbility2`, `ReqAbility3`, `ReqLevel`, `VerifiedBuild`)
SELECT DISTINCT 17, ts.`SpellId`, ts.`MoneyCost`, ts.`ReqSkillLine`, ts.`ReqSkillRank`, ts.`ReqAbility1`, ts.`ReqAbility2`, ts.`ReqAbility3`, ts.`ReqLevel`, -1812
FROM `trainer_spell` ts JOIN `trainer` t ON t.`Id` = 17 AND t.`Type` = 0 AND t.`Requirement` = 8
WHERE ts.`TrainerId` IN (16) AND ts.`ReqLevel` <= 5 AND ts.`SpellId` IN (118, 122, 205, 5143, 5505, 7300); -- Mage: 6 spells
INSERT IGNORE INTO `trainer_spell` (`TrainerId`, `SpellId`, `MoneyCost`, `ReqSkillLine`, `ReqSkillRank`, `ReqAbility1`, `ReqAbility2`, `ReqAbility3`, `ReqLevel`, `VerifiedBuild`)
SELECT DISTINCT 32, ts.`SpellId`, ts.`MoneyCost`, ts.`ReqSkillLine`, ts.`ReqSkillRank`, ts.`ReqAbility1`, ts.`ReqAbility2`, ts.`ReqAbility3`, ts.`ReqLevel`, -1812
FROM `trainer_spell` ts JOIN `trainer` t ON t.`Id` = 32 AND t.`Type` = 0 AND t.`Requirement` = 9
WHERE ts.`TrainerId` IN (31) AND ts.`ReqLevel` <= 5 AND ts.`SpellId` IN (696, 707, 980, 1120, 5782, 6201, 697); -- Warlock: 7 spells
INSERT IGNORE INTO `trainer_spell` (`TrainerId`, `SpellId`, `MoneyCost`, `ReqSkillLine`, `ReqSkillRank`, `ReqAbility1`, `ReqAbility2`, `ReqAbility3`, `ReqLevel`, `VerifiedBuild`)
SELECT DISTINCT 34, ts.`SpellId`, ts.`MoneyCost`, ts.`ReqSkillLine`, ts.`ReqSkillRank`, ts.`ReqAbility1`, ts.`ReqAbility2`, ts.`ReqAbility3`, ts.`ReqLevel`, -1812
FROM `trainer_spell` ts JOIN `trainer` t ON t.`Id` = 34 AND t.`Type` = 0 AND t.`Requirement` = 11
WHERE ts.`TrainerId` IN (33) AND ts.`ReqLevel` <= 5 AND ts.`SpellId` IN (99, 339, 1058, 5186, 5232, 8924, 16689, 5487, 6795, 6807); -- Druid: 10 spells

-- 6) Epic class mounts at 17 without Journeyman Riding: Charger (23214), Summon Charger (34767) and Dreadsteed (23161)
--    no longer need Journeyman Riding (33391) at the trainer (ReqAbility) or in spell_required. The core casts a known
--    mount without checking Riding, and the client does not check it either; the speed is the spell's own (100%).
--    Other mounts keep their requirements.
UPDATE `trainer_spell` SET `ReqAbility1` = 0 WHERE `SpellId` IN (23214, 34767, 23161) AND `ReqAbility1` = 33391;
UPDATE `trainer_spell` SET `ReqAbility2` = 0 WHERE `SpellId` IN (23214, 34767, 23161) AND `ReqAbility2` = 33391;
UPDATE `trainer_spell` SET `ReqAbility3` = 0 WHERE `SpellId` IN (23214, 34767, 23161) AND `ReqAbility3` = 33391;
DELETE FROM `spell_required` WHERE `spell_id` IN (23214, 34767, 23161) AND `req_spell` = 33391;
