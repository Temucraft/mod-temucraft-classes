/*
 * This program is free software; you can redistribute it and/or modify it
 * under the terms of the GNU General Public License as published by the
 * Free Software Foundation; either version 2 of the License, or (at your
 * option) any later version.
 */

// Early spells (Temucraft.Classes.EarlySpells): class spells come earlier (mod_temucraft_early_spells.sql), and the
// spells only class quests taught are also sold at the class trainer. When a player learns such a spell another way
// (trainer, a bot's level up, a GM) the quests that teach it are marked done, without rewards, so the quests after
// them still unlock. mod_temucraft_early_spell_quest lists spell -> quests.
//  - Only quests the player's class and race may take, with no quest of that spell in the log or already done. A player
//    who does the quest (or has one of them in the log) gets nothing extra: the quest teaches the spell as usual.
//  - The quests before a marked quest in its chain are marked too (positive previous quests), and the other quests of
//    an "all of them" exclusive group (a negative group). A "one of them" group needs nothing: one done closes it.
// 0 = off: the SQL levels and trainer rows stay (mod_temucraft_early_spells.sql), but nothing is marked.

#include "Config.h"
#include "DatabaseEnv.h"
#include "Log.h"
#include "ObjectMgr.h"
#include "Player.h"
#include "QuestDef.h"
#include "ScriptMgr.h"
#include <unordered_map>
#include <unordered_set>
#include <vector>

namespace
{
    bool enabled = true;
    std::unordered_map<uint32, std::vector<uint32>> spellQuests;   // spell -> quests that teach it

    void Load()
    {
        spellQuests.clear();
        uint32 count = 0;
        if (QueryResult r = WorldDatabase.Query("SELECT `SpellId`, `QuestId` FROM `mod_temucraft_early_spell_quest`"))
            do
            {
                Field* f = r->Fetch();
                if (sObjectMgr->GetQuestTemplate(f[1].Get<uint32>()))
                {
                    spellQuests[f[0].Get<uint32>()].push_back(f[1].Get<uint32>());
                    ++count;
                }
            } while (r->NextRow());
        LOG_INFO("module", "mod-temucraft-classes: early spells: {} quests for {} spells", count, spellQuests.size());
    }

    bool Fits(Player* player, Quest const* quest)
    {
        return player->SatisfyQuestClass(quest, false) && player->SatisfyQuestRace(quest, false);
    }

    void Mark(Player* player, uint32 questId, std::unordered_set<uint32>& seen, uint32& marked)
    {
        if (!seen.insert(questId).second)
            return;
        Quest const* quest = sObjectMgr->GetQuestTemplate(questId);
        if (!quest || !Fits(player, quest) || player->GetQuestStatus(questId) != QUEST_STATUS_NONE)
            return;   // not for this character, or already in the log or done

        player->SetRewardedQuest(questId);   // saved with the character; no rewards
        ++marked;

        for (int32 prev : quest->prevQuests)
            if (prev > 0)
                Mark(player, uint32(prev), seen, marked);

        if (quest->GetExclusiveGroup() < 0)
        {
            auto range = sObjectMgr->mExclusiveQuestGroups.equal_range(quest->GetExclusiveGroup());
            for (auto itr = range.first; itr != range.second; ++itr)
                Mark(player, itr->second, seen, marked);
        }
    }
}

class TemucraftEarlySpells_World : public WorldScript
{
public:
    TemucraftEarlySpells_World() : WorldScript("TemucraftEarlySpells_World", { WORLDHOOK_ON_AFTER_CONFIG_LOAD, WORLDHOOK_ON_STARTUP }) { }

    void OnAfterConfigLoad(bool /*reload*/) override
    {
        enabled = sConfigMgr->GetOption<bool>("Temucraft.Classes.EarlySpells", true);
    }

    void OnStartup() override { Load(); }
};

class TemucraftEarlySpells_Player : public PlayerScript
{
public:
    TemucraftEarlySpells_Player() : PlayerScript("TemucraftEarlySpells_Player", { PLAYERHOOK_ON_LEARN_SPELL }) { }

    void OnPlayerLearnSpell(Player* player, uint32 spellId) override
    {
        if (!enabled)
            return;
        auto itr = spellQuests.find(spellId);
        if (itr == spellQuests.end())
            return;

        // learned from one of its quests (the reward is cast while the quest is still in the log), or on one now
        for (uint32 questId : itr->second)
            if (Quest const* quest = sObjectMgr->GetQuestTemplate(questId))
                if (Fits(player, quest) && player->GetQuestStatus(questId) != QUEST_STATUS_NONE)
                    return;

        std::unordered_set<uint32> seen;
        uint32 marked = 0;
        for (uint32 questId : itr->second)
            Mark(player, questId, seen, marked);

        if (marked && player->IsInWorld())
            player->UpdateForQuestWorldObjects();
        if (marked)
            LOG_DEBUG("module", "mod-temucraft-classes: early spells: {} learned spell {}, {} quests marked done",
                player->GetName(), spellId, marked);
    }
};

void AddTemucraftEarlySpellsScripts()
{
    new TemucraftEarlySpells_World();
    new TemucraftEarlySpells_Player();
}
