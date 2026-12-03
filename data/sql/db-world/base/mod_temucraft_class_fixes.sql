-- mod-temucraft-classes: class fixes (2026-12-03). Re-runnable.
-- The spell data parts (druid utility in forms, Heating Up charge, Summon Hawk, Oath of Light) are made at startup in
-- TemucraftClassTweaks.cpp / TemucraftTalents.cpp, with their Temucraft.ClassTweaks.* / Temucraft.Talents.* settings.

-- Touch of the Grave (95148): no proc on targets held by crowd control that damage breaks
-- One proc roll per AoE wave (and per Arcane Missiles cast): Fingers of Frost, Arcane Concentration, Brain Freeze,
-- Omen of Clarity (Temucraft.Talents.OneProcRollPerWave)
DELETE FROM `spell_script_names` WHERE `ScriptName` IN ('spell_temucraft_touch_of_the_grave', 'spell_temucraft_one_roll_per_wave');
INSERT INTO `spell_script_names` (`spell_id`, `ScriptName`) VALUES
(95148, 'spell_temucraft_touch_of_the_grave'),
(44543, 'spell_temucraft_one_roll_per_wave'), (44545, 'spell_temucraft_one_roll_per_wave'),
(11213, 'spell_temucraft_one_roll_per_wave'), (12574, 'spell_temucraft_one_roll_per_wave'),
(12575, 'spell_temucraft_one_roll_per_wave'), (12576, 'spell_temucraft_one_roll_per_wave'),
(12577, 'spell_temucraft_one_roll_per_wave'),
(44546, 'spell_temucraft_one_roll_per_wave'), (44548, 'spell_temucraft_one_roll_per_wave'),
(44549, 'spell_temucraft_one_roll_per_wave'),
(16864, 'spell_temucraft_one_roll_per_wave');

-- Dark Inspiration (95179/95181/95183/95185/95187, the party Spirit buffs of ranks 1-5): one per group, the strongest
-- wins (stack rule 4 = exclusive highest), so two shadow priests no longer stack it
DELETE FROM `spell_group` WHERE `id` = 95179;
INSERT INTO `spell_group` (`id`, `spell_id`) VALUES
(95179, 95179), (95179, 95181), (95179, 95183), (95179, 95185), (95179, 95187);
DELETE FROM `spell_group_stack_rules` WHERE `group_id` = 95179;
INSERT INTO `spell_group_stack_rules` (`group_id`, `stack_rule`, `description`) VALUES
(95179, 4, 'Dark Inspiration: one per group, the highest');

-- Unbridled Wrath (12322, 12999, 13000-13002): Heroic Strike and Cleave are instant in Temucraft (no "on next swing"),
-- so they count as melee abilities, not auto attacks, and the stock proc (auto attacks only) missed them.
-- Now: auto attacks plus Heroic Strike (0x40) and Cleave (0x400000), same 3/6/9/12/15 procs per minute.
DELETE FROM `spell_proc` WHERE `SpellId` IN (12322, 12999, 13000, 13001, 13002);
INSERT INTO `spell_proc` (`SpellId`, `SchoolMask`, `SpellFamilyName`, `SpellFamilyMask0`, `SpellFamilyMask1`, `SpellFamilyMask2`,
    `ProcFlags`, `SpellTypeMask`, `SpellPhaseMask`, `HitMask`, `AttributesMask`, `DisableEffectsMask`, `ProcsPerMinute`, `Chance`,
    `Cooldown`, `Charges`) VALUES
(12322, 0, 4, 0x400040, 0, 0, 0x14, 1, 2, 0, 0, 0, 3, 0, 0, 0),
(12999, 0, 4, 0x400040, 0, 0, 0x14, 1, 2, 0, 0, 0, 6, 0, 0, 0),
(13000, 0, 4, 0x400040, 0, 0, 0x14, 1, 2, 0, 0, 0, 9, 0, 0, 0),
(13001, 0, 4, 0x400040, 0, 0, 0x14, 1, 2, 0, 0, 0, 12, 0, 0, 0),
(13002, 0, 4, 0x400040, 0, 0, 0x14, 1, 2, 0, 0, 0, 15, 0, 0, 0);

-- Summon Hawk's hawk: its own AI (npc_temucraft_hawk, TemucraftTalents.cpp)
UPDATE `creature_template` SET `ScriptName` = 'npc_temucraft_hawk' WHERE `entry` = 601990;
