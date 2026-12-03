/*
 * mod-temucraft-classes: class fixes and feel changes (2026-12-03), each with its Temucraft.ClassTweaks.* setting
 * (conf/mod-temucraft-class-tweaks.conf.dist):
 *
 *   SapNoSkillGain               Sap gives no weapon skill-ups.
 *   DemonArmorOffOnTalentReset   Demon Skin, Demon Armor and Fel Armor end when talents are reset or the spec is
 *                                switched, so a Demonic Aegis bonus can't stay on the armor without the talent.
 *   CreatureStunDiminishing      Stuns from creatures on players now have diminishing returns too (players' stuns on
 *                                creatures already had them). Bosses are left out.
 *   TwoHandedSpecHoly            Two-Handed Weapon Specialization (paladin) also adds to Holy damage (Seals,
 *                                Judgements...) while a two-handed weapon is equipped.
 *   Pets.*                       Stronger pets: health and damage in percent for warlock demons, the Imp and hunter
 *                                pets.
 *   Consumables.Percent          Food, drinks, bandages and healing / mana potions restore more.
 */

#include "TemucraftLocked.h"
#include "Config.h"
#include "Creature.h"
#include "DBCStores.h"
#include "GameTime.h"
#include "Pet.h"
#include "Player.h"
#include "ScriptMgr.h"
#include "Spell.h"
#include "SpellAuraEffects.h"
#include "SpellAuras.h"
#include "SpellInfo.h"
#include "SpellMgr.h"
#include "UnitScript.h"
#include <algorithm>
#include <cmath>
#include <list>

namespace
{
    constexpr uint32 NPC_IMP_ENTRY = 416;
    constexpr uint32 SPELL_TWO_HANDED_SPEC[] = { 20111, 20112, 20113 };
    // first ranks of Demon Skin, Demon Armor, Fel Armor
    constexpr uint32 DEMON_ARMOR_FIRST_RANKS[] = { 687, 706, 28176 };

    struct FixSettings
    {
        bool sapNoSkillGain = true;
        bool demonArmorOff = true;
        bool creatureStunDr = true;
        int32 warlockPetHealth = 15, warlockPetDamage = 5, impDamage = 15;
        int32 hunterPetHealth = 10, hunterPetDamage = 5;
        uint32 petHealthAura = 115408;   // "Maximum health increased by $s1%", passive and hidden; the amount is set here
    } fix;

    // Sap: the time (game ms) a player last cast it; skill-ups in that same update are Sap's
    Temucraft::LockedMap<ObjectGuid::LowType, uint64> sSapTime;

    bool IsSap(SpellInfo const* info)
    {
        return info->SpellFamilyName == SPELLFAMILY_ROGUE && (info->SpellFamilyFlags[0] & 0x80) && info->HasAura(SPELL_AURA_MOD_STUN);
    }

    bool IsWeaponSkill(uint32 skill)
    {
        SkillLineEntry const* line = sSkillLineStore.LookupEntry(skill);
        return line && line->categoryId == SKILL_CATEGORY_WEAPON;
    }

    // spell data, read straight from the config (spells load before the world scripts' config hook runs on some setups)
    float ConsumablePercent()
    {
        static float const pct = std::clamp(sConfigMgr->GetOption<float>("Temucraft.ClassTweaks.Consumables.Percent", 25.0f), -90.0f, 500.0f);
        return pct;
    }

    bool IsConsumableAmount(SpellInfo const* spell, SpellEffectInfo const& effect)
    {
        if (spell->SpellFamilyName == SPELLFAMILY_GENERIC && (spell->AuraInterruptFlags & AURA_INTERRUPT_FLAG_NOT_SEATED))
        {
            // food and drink: sit down, health / mana per tick (Food, Drink, the old combined foods)
            if (effect.Effect == SPELL_EFFECT_APPLY_AURA)
                switch (effect.ApplyAuraName)
                {
                    case SPELL_AURA_MOD_REGEN: case SPELL_AURA_MOD_POWER_REGEN: case SPELL_AURA_OBS_MOD_HEALTH:
                    case SPELL_AURA_OBS_MOD_POWER: case SPELL_AURA_PERIODIC_DUMMY:
                        return true;
                    default:
                        return false;
                }
            return false;
        }
        // bandages (First Aid): a channelled heal over time with the bandage mechanic
        if (spell->Mechanic == MECHANIC_BANDAGE && effect.Effect == SPELL_EFFECT_APPLY_AURA && effect.ApplyAuraName == SPELL_AURA_PERIODIC_HEAL)
            return true;
        // healing and mana potions: the potion family, sharing the potion cooldown category (4)
        if (spell->SpellFamilyName == SPELLFAMILY_POTION && spell->GetCategory() == 4)
            return effect.Effect == SPELL_EFFECT_HEAL || (effect.Effect == SPELL_EFFECT_ENERGIZE && effect.MiscValue == POWER_MANA);
        return false;
    }

    void TuneFixSpell(SpellInfo* spell)
    {
        // Consumables restore more: base points and dice together (only amounts above zero)
        float const pct = ConsumablePercent();
        if (pct != 0.0f)
            for (SpellEffectInfo& effect : spell->_GetEffects())
                if (effect.Effect && effect.BasePoints + effect.DieSides > 0 && IsConsumableAmount(spell, effect))
                {
                    effect.BasePoints = int32(std::lround(effect.BasePoints * (1.0f + pct / 100.0f)));
                    effect.DieSides = int32(std::lround(effect.DieSides * (1.0f + pct / 100.0f)));
                }

        // Two-Handed Weapon Specialization: physical and Holy (the aura still needs a two-handed weapon)
        static bool const twoHandedHoly = sConfigMgr->GetOption<bool>("Temucraft.ClassTweaks.TwoHandedSpecHoly", true);
        if (twoHandedHoly && std::find(std::begin(SPELL_TWO_HANDED_SPEC), std::end(SPELL_TWO_HANDED_SPEC), spell->Id) != std::end(SPELL_TWO_HANDED_SPEC))
            for (SpellEffectInfo& effect : spell->_GetEffects())
                if (effect.ApplyAuraName == SPELL_AURA_MOD_DAMAGE_PERCENT_DONE)
                    effect.MiscValue |= SPELL_SCHOOL_MASK_HOLY;
    }

    bool IsWarlockPet(Unit* unit)
    {
        Pet* pet = unit ? unit->ToPet() : nullptr;
        return pet && pet->getPetType() == SUMMON_PET && pet->GetOwner() && pet->GetOwner()->getClass() == CLASS_WARLOCK;
    }

    bool IsHunterPet(Unit* unit)
    {
        Pet* pet = unit ? unit->ToPet() : nullptr;
        return pet && pet->getPetType() == HUNTER_PET;
    }

    int32 PetDamagePercent(Unit* attacker)
    {
        if (IsHunterPet(attacker))
            return fix.hunterPetDamage;
        if (IsWarlockPet(attacker))
            return attacker->GetEntry() == NPC_IMP_ENTRY ? fix.impDamage : fix.warlockPetDamage;
        return 0;
    }

    void RemoveDemonArmor(Player* player)
    {
        if (!fix.demonArmorOff || player->getClass() != CLASS_WARLOCK)
            return;
        player->RemoveOwnedAuras([](Aura const* aura)
        {
            uint32 const first = sSpellMgr->GetFirstSpellInChain(aura->GetId());
            return std::find(std::begin(DEMON_ARMOR_FIRST_RANKS), std::end(DEMON_ARMOR_FIRST_RANKS), first) != std::end(DEMON_ARMOR_FIRST_RANKS);
        });
    }
}

class TemucraftClassFixes_SpellData : public GlobalScript
{
public:
    TemucraftClassFixes_SpellData() : GlobalScript("TemucraftClassFixes_SpellData", { GLOBALHOOK_ON_LOAD_SPELL_CUSTOM_ATTR }) { }

    void OnLoadSpellCustomAttr(SpellInfo* spell) override
    {
        TuneFixSpell(spell);
    }
};

class TemucraftClassFixes_Player : public PlayerScript
{
public:
    TemucraftClassFixes_Player() : PlayerScript("TemucraftClassFixes_Player", { PLAYERHOOK_ON_SPELL_CAST,
        PLAYERHOOK_ON_CAN_UPDATE_SKILL, PLAYERHOOK_ON_TALENTS_RESET, PLAYERHOOK_ON_AFTER_SPEC_SLOT_CHANGED,
        PLAYERHOOK_ON_AFTER_GUARDIAN_INIT_STATS_FOR_LEVEL, PLAYERHOOK_ON_LOGOUT }) { }

    void OnPlayerSpellCast(Player* player, Spell* spell, bool /*skipCheck*/) override
    {
        if (fix.sapNoSkillGain && spell && IsSap(spell->GetSpellInfo()))
            sSapTime[player->GetGUID().GetCounter()] = uint64(GameTime::GetGameTimeMS().count());
    }

    bool OnPlayerCanUpdateSkill(Player* player, uint32 skillId) override
    {
        if (!fix.sapNoSkillGain || !IsWeaponSkill(skillId))
            return true;
        auto itr = sSapTime.find(player->GetGUID().GetCounter());
        return itr == sSapTime.end() || itr->second != uint64(GameTime::GetGameTimeMS().count());
    }

    void OnPlayerTalentsReset(Player* player, bool /*noCost*/) override
    {
        RemoveDemonArmor(player);
    }

    void OnPlayerAfterSpecSlotChanged(Player* player, uint8 /*newSlot*/) override
    {
        RemoveDemonArmor(player);
    }

    // pet health: the hidden "maximum health +N%" aura, set again each time the pet's stats are made
    void OnPlayerAfterGuardianInitStatsForLevel(Player* /*player*/, Guardian* guardian) override
    {
        int32 const pct = IsHunterPet(guardian) ? fix.hunterPetHealth : IsWarlockPet(guardian) ? fix.warlockPetHealth : 0;
        if (!fix.petHealthAura || !sSpellMgr->GetSpellInfo(fix.petHealthAura))
            return;
        Aura* aura = guardian->GetAura(fix.petHealthAura);
        if (pct <= 0)
        {
            if (aura)
                guardian->RemoveAurasDueToSpell(fix.petHealthAura);
            return;
        }
        if (!aura)
            aura = guardian->AddAura(fix.petHealthAura, guardian);
        if (aura)
            if (AuraEffect* effect = aura->GetEffect(EFFECT_0))
                if (effect->GetAmount() != pct)
                {
                    effect->ChangeAmount(pct);
                    guardian->SetFullHealth();
                }
    }

    void OnPlayerLogout(Player* player) override
    {
        sSapTime.erase(player->GetGUID().GetCounter());
    }
};

class TemucraftClassFixes_Unit : public UnitScript
{
public:
    TemucraftClassFixes_Unit() : UnitScript("TemucraftClassFixes_Unit", true, { UNITHOOK_ON_AURA_APPLY,
        UNITHOOK_MODIFY_MELEE_DAMAGE, UNITHOOK_MODIFY_SPELL_DAMAGE_TAKEN, UNITHOOK_MODIFY_PERIODIC_DAMAGE_AURAS_TICK }) { }

    // Stuns from creatures on players: count them for diminishing returns, as a player's stun would. The stun that
    // lands keeps its full time; the next ones within 15 sec are halved, then quartered, then the player is immune.
    void OnAuraApply(Unit* unit, Aura* aura) override
    {
        if (!fix.creatureStunDr || !unit || !aura || !unit->IsPlayer())
            return;
        if (aura->GetType() != UNIT_AURA_TYPE)
            return;
        DiminishingGroup const group = static_cast<UnitAura*>(aura)->GetDiminishGroup();
        if (group != DIMINISHING_STUN && group != DIMINISHING_CONTROLLED_STUN && group != DIMINISHING_OPENING_STUN)
            return;
        Unit* caster = aura->GetCaster();
        if (!caster || caster == unit || caster->IsCharmedOwnedByPlayerOrPlayer())
            return;   // players' and pets' stuns are counted by the core
        if (Creature* creature = caster->ToCreature())
            if (creature->isWorldBoss() || creature->IsDungeonBoss())
                return;
        unit->IncrDiminishing(group);
    }

    void ModifyMeleeDamage(Unit* /*target*/, Unit* attacker, uint32& damage) override
    {
        if (int32 pct = PetDamagePercent(attacker))
            damage = uint32(std::max<int64>(0, int64(damage) + int64(damage) * pct / 100));
    }

    void ModifySpellDamageTaken(Unit* /*target*/, Unit* attacker, int32& damage, SpellInfo const* /*spellInfo*/) override
    {
        if (damage > 0)
            if (int32 pct = PetDamagePercent(attacker))
                damage += damage * pct / 100;
    }

    void ModifyPeriodicDamageAurasTick(Unit* /*target*/, Unit* attacker, uint32& damage, SpellInfo const* /*spellInfo*/) override
    {
        if (int32 pct = PetDamagePercent(attacker))
            damage = uint32(std::max<int64>(0, int64(damage) + int64(damage) * pct / 100));
    }
};

class TemucraftClassFixes_World : public WorldScript
{
public:
    TemucraftClassFixes_World() : WorldScript("TemucraftClassFixes_World", { WORLDHOOK_ON_AFTER_CONFIG_LOAD }) { }

    void OnAfterConfigLoad(bool /*reload*/) override
    {
        fix.sapNoSkillGain = sConfigMgr->GetOption<bool>("Temucraft.ClassTweaks.SapNoSkillGain", true);
        fix.demonArmorOff = sConfigMgr->GetOption<bool>("Temucraft.ClassTweaks.DemonArmorOffOnTalentReset", true);
        fix.creatureStunDr = sConfigMgr->GetOption<bool>("Temucraft.ClassTweaks.CreatureStunDiminishing", true);
        fix.warlockPetHealth = std::clamp(sConfigMgr->GetOption<int32>("Temucraft.ClassTweaks.Pets.WarlockHealthPercent", 15), 0, 500);
        fix.warlockPetDamage = std::clamp(sConfigMgr->GetOption<int32>("Temucraft.ClassTweaks.Pets.WarlockDamagePercent", 5), -90, 500);
        fix.impDamage = std::clamp(sConfigMgr->GetOption<int32>("Temucraft.ClassTweaks.Pets.ImpDamagePercent", 15), -90, 500);
        fix.hunterPetHealth = std::clamp(sConfigMgr->GetOption<int32>("Temucraft.ClassTweaks.Pets.HunterHealthPercent", 10), 0, 500);
        fix.hunterPetDamage = std::clamp(sConfigMgr->GetOption<int32>("Temucraft.ClassTweaks.Pets.HunterDamagePercent", 5), -90, 500);
        fix.petHealthAura = sConfigMgr->GetOption<uint32>("Temucraft.ClassTweaks.Pets.HealthAuraSpell", 115408);
    }
};

void AddTemucraftClassFixesScripts()
{
    new TemucraftClassFixes_SpellData();
    new TemucraftClassFixes_Player();
    new TemucraftClassFixes_Unit();
    new TemucraftClassFixes_World();
}
