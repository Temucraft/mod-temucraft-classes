/*
 * mod-temucraft-classes: AoE target caps for player damage and melee AoE (Temucraft.Classes.AoECap).
 *
 * Stock 3.3.5 caps a few player AoE attacks at a handful of targets: Whirlwind 4 (also its off-hand part and the
 * Whirlwinds of Bladestorm), Divine Storm (5 in our Spell.dbc), Cleave 2, Hammer of the Righteous 3, Shadow Cleave
 * (Metamorphosis) 3. At startup, and on .reload config, these get the cap from the config instead (20 as in retail,
 * 0 = no cap, -1 = the stock caps). Cleave, Hammer of the Righteous and Shadow Cleave are "chain" melee attacks:
 * their effect's chain target count is changed; glyphs that add targets (Glyph of Cleaving) still add theirs.
 *
 * Left as they are on purpose: chain spells and smart heals (Chain Lightning, Chain Heal, Multi-Shot, Avenger's
 * Shield, Circle of Healing, Wild Growth, Prayer of Mending), crowd control (Intimidating Shout, Howl of Terror,
 * Psychic Scream, Mass Dispel), procs (Seal of Command) and everything of the Death Knight. Swipe (Bear and Cat)
 * has no real cap already. Blade Flurry and Starfall are limited in core spell scripts, not in the spell data.
 * The client's tooltips read the cap from the client's Spell.dbc ($i, $x1): they show the stock numbers until
 * patch-T's Spell.dbc gets the same values.
 */
#include "Config.h"
#include "Log.h"
#include "ScriptMgr.h"
#include "SpellInfo.h"
#include "SpellMgr.h"
#include "StringConvert.h"
#include "Tokenize.h"
#include "WorldScript.h"

#include <unordered_map>
#include <vector>

namespace
{
    // MaxAffectedTargets caps
    std::vector<uint32> const MaxTargetSpells = {
        1680,   // Whirlwind
        44949,  // Whirlwind (off-hand)
        50622,  // Whirlwind (Bladestorm)
        53385,  // Divine Storm
        53383,  // Divine Storm (second copy in Spell.dbc)
    };

    // Chain melee attacks: the chain target count of effect 0
    std::vector<uint32> const ChainSpells = {
        845, 7369, 11608, 11609, 20569, 25231, 47519, 47520,   // Cleave, ranks 1-8
        53595,  // Hammer of the Righteous
        50581,  // Shadow Cleave (Metamorphosis)
    };

    constexpr uint32 CHAIN_NO_CAP = 255;   // "no cap" for chain attacks: more than can stand in front of you

    struct Stock { uint32 maxTargets = 0; uint32 chain = 0; };
    std::unordered_map<uint32, Stock> sStock;   // the values before the first change

    SpellInfo* Mutable(uint32 spellId)
    {
        return const_cast<SpellInfo*>(sSpellMgr->GetSpellInfo(spellId));
    }

    void Apply()
    {
        int32 cap = sConfigMgr->GetOption<int32>("Temucraft.Classes.AoECap", 20);
        std::vector<uint32> maxTargetSpells = MaxTargetSpells;
        std::string const extra = sConfigMgr->GetOption<std::string>("Temucraft.Classes.AoECap.ExtraSpells", "");
        for (std::string_view id : Acore::Tokenize(extra, ',', false))
            if (Optional<uint32> spell = Acore::StringTo<uint32>(id))
                maxTargetSpells.push_back(*spell);

        uint32 changed = 0;
        for (uint32 spellId : maxTargetSpells)
        {
            SpellInfo* info = Mutable(spellId);
            if (!info)
                continue;
            Stock& stock = sStock.try_emplace(spellId, Stock{ info->MaxAffectedTargets, info->Effects[EFFECT_0].ChainTarget }).first->second;
            if (!stock.maxTargets)
                continue;   // no cap to begin with
            info->MaxAffectedTargets = cap < 0 ? stock.maxTargets : uint32(cap);
            ++changed;
        }
        for (uint32 spellId : ChainSpells)
        {
            SpellInfo* info = Mutable(spellId);
            if (!info)
                continue;
            Stock& stock = sStock.try_emplace(spellId, Stock{ info->MaxAffectedTargets, info->Effects[EFFECT_0].ChainTarget }).first->second;
            if (stock.chain < 2)
                continue;
            info->Effects[EFFECT_0].ChainTarget = cap < 0 ? stock.chain : cap == 0 ? CHAIN_NO_CAP : uint32(cap);
            ++changed;
        }
        LOG_INFO("module", "mod-temucraft-classes: AoE caps {} on {} spells (Temucraft.Classes.AoECap)",
            cap < 0 ? std::string("stock") : cap == 0 ? std::string("off (no cap)") : std::to_string(cap), changed);
    }
}

class TemucraftAoECap_World : public WorldScript
{
public:
    TemucraftAoECap_World() : WorldScript("TemucraftAoECap_World", { WORLDHOOK_ON_AFTER_CONFIG_LOAD, WORLDHOOK_ON_STARTUP }) { }

    void OnAfterConfigLoad(bool reload) override
    {
        if (reload)
            Apply();
    }

    void OnStartup() override
    {
        Apply();
    }
};

void AddTemucraftAoECapScripts()
{
    new TemucraftAoECap_World();
}
