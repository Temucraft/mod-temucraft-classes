-- mod-temucraft-classes: new warlocks no longer start with their Imp out. They know Summon Imp and have it on their
-- action bar instead (TemucraftStartingPetGrant.cpp, Temucraft.ClassChanges.StartingPetReady; with that at 0 the code
-- summons the Imp as before). This removes the old cast row. Re-runnable.
-- Hunters get their starting pet from modpak F-128 in mod-worgoblin-high-elf (player_starting_pet); the code dismisses it.
DELETE FROM `playercreateinfo_cast_spell` WHERE `classMask` = 256 AND `spell` = 688;
