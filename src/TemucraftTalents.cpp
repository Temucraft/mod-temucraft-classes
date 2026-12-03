/*
 * mod-temucraft-classes: scripts for the custom talents that spell data can't do alone.
 *
 *   Bloom (95145)               Rejuvenation or Regrowth running out heals the target for 100% of the druid's Spirit
 *                               (50% when dispelled): spell_temucraft_bloom on every rank of both (spell_script_names).
 *   Templar's Bulwark (95147)   the absorb shield is the paladin's maximum health.
 *   Lone Wolf (95150)           +20% damage (95151) while the hunter has no pet out.
 *   Focused Fire (95152/95153)  +1%/+2% damage (95154) while the pet is out.
 * Batch 4: Predatory Discipline, Spearing Strike, Arcane Wrath, Light's Vigil, Unsealed Wrath, Bane of Havoc,
 *   Demonic Energies, Demonic Brand, Lingering Rage (below).
 * The rest (Heating Up, Touch of the Grave, Reckless Swings, ...) is spell data plus spell_proc rows in data/sql.
 * Class fixes (2026-12-03, below): Heating Up is used up by Pyroblast, Touch of the Grave leaves crowd control alone,
 *   Summon Hawk's hawk (its own AI, scales with the hunter, leaves with Dismiss Pet, no longer replaces the pet),
 *   Oath of Light lasts an hour, and strong procs (Fingers of Frost, Clearcasting, Brain Freeze, Omen of Clarity) roll
 *   once per AoE wave and once per Arcane Missiles.
 */

#include "TemucraftLocked.h"
#include "Config.h"
#include "Player.h"
#include "ScriptMgr.h"
#include "SpellAuraEffects.h"
#include "SpellAuras.h"
#include "SpellScript.h"
#include "SpellScriptLoader.h"
#include "Pet.h"
#include "GameTime.h"
#include "Group.h"
#include "ObjectAccessor.h"
#include "SpellMgr.h"
#include "UnitScript.h"
#include "CreatureScript.h"
#include "DBCStores.h"
#include "ScriptedCreature.h"
#include "TemporarySummon.h"
#include <list>

#include <unordered_map>

namespace
{
    constexpr uint32 SPELL_BLOOM_TALENT = 95145;
    constexpr uint32 SPELL_BLOOM_HEAL = 95146;

    // Temucraft.Talents.* (see the conf)
    struct TalentSettings
    {
        float bloomExpire = 1.0f, bloomDispel = 0.5f;
        int32 spearingMultiplier = 2;
        float arcaneWrathMana = 0.05f;
        float vigilRange = 30.0f;
        float energiesPetMana = 0.10f, energiesPetHeal = 0.04f;
        float havocRange = 60.0f, havocSplash = 0.15f;
        int32 brandPerRank = 10;
        uint32 lingeringRageMs = 2000;
        bool graveSkipsCrowdControl = true;
        bool oneRollPerWave = true;
        float hawkApPercent = 0.40f, hawkDamagePerLevel = 1.5f;
    } talents;
}

class spell_temucraft_bloom : public AuraScript
{
    PrepareAuraScript(spell_temucraft_bloom);

    void HandleRemove(AuraEffect const* /*aurEff*/, AuraEffectHandleModes /*mode*/)
    {
        AuraRemoveMode removeMode = GetTargetApplication()->GetRemoveMode();
        if (removeMode != AURA_REMOVE_BY_EXPIRE && removeMode != AURA_REMOVE_BY_ENEMY_SPELL)
            return;
        Unit* caster = GetCaster();
        Unit* target = GetTarget();
        if (!caster || !target || !target->IsAlive() || !caster->HasAura(SPELL_BLOOM_TALENT))
            return;
        int32 heal = int32(caster->GetStat(STAT_SPIRIT) * (removeMode == AURA_REMOVE_BY_EXPIRE ? talents.bloomExpire : talents.bloomDispel));
        if (heal > 0)
            caster->CastCustomSpell(target, SPELL_BLOOM_HEAL, &heal, nullptr, nullptr, true);
    }

    void Register() override
    {
        AfterEffectRemove += AuraEffectRemoveFn(spell_temucraft_bloom::HandleRemove, EFFECT_ALL, SPELL_AURA_PERIODIC_HEAL,
            AURA_EFFECT_HANDLE_REAL);
    }
};

class spell_temucraft_templars_bulwark : public AuraScript
{
    PrepareAuraScript(spell_temucraft_templars_bulwark);

    void CalculateAmount(AuraEffect const* /*aurEff*/, int32& amount, bool& canBeRecalculated)
    {
        canBeRecalculated = false;
        if (Unit* caster = GetCaster())
            amount = int32(caster->GetMaxHealth());
    }

    void Register() override
    {
        DoEffectCalcAmount += AuraEffectCalcAmountFn(spell_temucraft_templars_bulwark::CalculateAmount, EFFECT_0,
            SPELL_AURA_SCHOOL_ABSORB);
    }
};

// Lone Wolf and Focused Fire follow the pet, checked every second
class TemucraftTalents_Player : public PlayerScript
{
public:
    TemucraftTalents_Player() : PlayerScript("TemucraftTalents_Player", { PLAYERHOOK_ON_UPDATE }) { }

    void OnPlayerUpdate(Player* player, uint32 diff) override
    {
        if (player->getClass() != CLASS_HUNTER)
            return;
        uint32& timer = _timers[player->GetGUID().GetCounter()];
        if (timer > diff)
        {
            timer -= diff;
            return;
        }
        timer = 1000;
        bool pet = player->GetPet() != nullptr;
        Toggle(player, 95151, player->HasSpell(95150) && !pet, 0);
        int32 focused = player->HasSpell(95153) ? 2 : player->HasSpell(95152) ? 1 : 0;
        Toggle(player, 95154, focused && pet, focused);
    }

private:
    Temucraft::LockedMap<ObjectGuid::LowType, uint32> _timers;

    static void Toggle(Player* player, uint32 spell, bool on, int32 amount)
    {
        Aura* aura = player->GetAura(spell);
        if (!on)
        {
            if (aura)
                player->RemoveAura(spell);
            return;
        }
        if (!aura)
            aura = player->AddAura(spell, player);
        if (aura && amount)
            if (AuraEffect* effect = aura->GetEffect(EFFECT_0))
                if (effect->GetAmount() != amount)
                    effect->ChangeAmount(amount);
    }
};

// ---- batch 4: talents that are mostly script ----------------------------------------------------
namespace
{
    constexpr uint32 SPELL_PREDATORY_DISCIPLINE = 95240;
    constexpr uint32 SPELLS_LINGERING_RAGE[] = { 95241, 95242, 95243, 95244, 95245 };
    constexpr uint32 SPELLS_DEMONIC_ENERGIES[] = { 95246, 95247 };
    constexpr uint32 SPELL_DEMONIC_ENERGIES_HEAL = 95270;
    constexpr uint32 SPELLS_DEMONIC_BRAND[] = { 95263, 95265, 95267 }; // +10/20/30%
    constexpr uint32 SPELL_BANE_OF_HAVOC = 95268;
    constexpr uint32 SPELL_BANE_OF_HAVOC_DAMAGE = 95269;
    constexpr uint32 SPELL_LIGHTS_VIGIL = 95237;
    constexpr uint32 SPELL_LIGHTS_VIGIL_HEAL = 95271;
    constexpr uint32 SPELL_JUDGEMENT_DAMAGE = 54158;

    int32 TalentRank(Unit const* unit, uint32 const* spells, size_t count)
    {
        for (size_t i = count; i > 0; --i)
            if (unit->HasAura(spells[i - 1]))
                return int32(i);
        return 0;
    }

    Temucraft::LockedMap<ObjectGuid, ObjectGuid> HavocTargets; // warlock -> cursed target
}

// Predatory Discipline: Ferocious Bite gives back the extra Energy it took (the damage was already counted)
class spell_temucraft_predatory_discipline : public SpellScript
{
    PrepareSpellScript(spell_temucraft_predatory_discipline);

    void Record(SpellEffIndex /*effIndex*/)
    {
        if (GetCaster()->HasAura(SPELL_PREDATORY_DISCIPLINE))
            _energy = GetCaster()->GetPower(POWER_ENERGY);
    }

    void Refund()
    {
        if (_energy < 0)
            return;
        int32 used = _energy - int32(GetCaster()->GetPower(POWER_ENERGY));
        if (used > 0)
            GetCaster()->ModifyPower(POWER_ENERGY, used);
        _energy = -1;
    }

    void Register() override
    {
        OnEffectLaunchTarget += SpellEffectFn(spell_temucraft_predatory_discipline::Record, EFFECT_0, SPELL_EFFECT_SCHOOL_DAMAGE);
        AfterHit += SpellHitFn(spell_temucraft_predatory_discipline::Refund);
    }

    int32 _energy = -1;
};

// Spearing Strike: double damage to giants, dragonkin and mounted targets, and knocks riders off
class spell_temucraft_spearing_strike : public SpellScript
{
    PrepareSpellScript(spell_temucraft_spearing_strike);

    void HandleHit()
    {
        Unit* target = GetHitUnit();
        if (!target)
            return;
        bool bonus = target->IsMounted();
        if (Creature* creature = target->ToCreature())
            bonus = bonus || creature->GetCreatureType() == CREATURE_TYPE_GIANT || creature->GetCreatureType() == CREATURE_TYPE_DRAGONKIN;
        if (bonus)
            SetHitDamage(GetHitDamage() * talents.spearingMultiplier);
        if (target->IsMounted())
        {
            target->RemoveAurasByType(SPELL_AURA_MOUNTED);
            target->Dismount();
        }
    }

    void Register() override
    {
        OnHit += SpellHitFn(spell_temucraft_spearing_strike::HandleHit);
    }
};

// Arcane Wrath: +5% of maximum mana as damage
class spell_temucraft_arcane_wrath : public SpellScript
{
    PrepareSpellScript(spell_temucraft_arcane_wrath);

    void HandleHit()
    {
        SetHitDamage(GetHitDamage() + int32(GetCaster()->GetMaxPower(POWER_MANA) * talents.arcaneWrathMana));
    }

    void Register() override
    {
        OnHit += SpellHitFn(spell_temucraft_arcane_wrath::HandleHit);
    }
};

// Light's Vigil: Holy Shock on a target with your vigil has no cooldown and heals the target's party
class spell_temucraft_lights_vigil : public SpellScript
{
    PrepareSpellScript(spell_temucraft_lights_vigil);

    void HandleHit()
    {
        Unit* caster = GetCaster();
        Unit* target = GetHitUnit();
        if (!target || !target->HasAura(SPELL_LIGHTS_VIGIL, caster->GetGUID()))
            return;
        target->RemoveAurasDueToSpell(SPELL_LIGHTS_VIGIL, caster->GetGUID());
        _reset = true;
        Player* targetPlayer = target->ToPlayer();
        Group* group = targetPlayer ? targetPlayer->GetGroup() : nullptr;
        if (!group)
            return;
        for (GroupReference* ref = group->GetFirstMember(); ref; ref = ref->next())
        {
            Player* member = ref->GetSource();
            if (member && member != target && member->IsAlive() && member->IsInMap(target) &&
                group->SameSubGroup(targetPlayer, member) && member->GetDistance(target) <= talents.vigilRange)
                caster->CastSpell(member, SPELL_LIGHTS_VIGIL_HEAL, true);
        }
    }

    void HandleAfterCast()
    {
        if (_reset)
            if (Player* player = GetCaster()->ToPlayer())
                player->RemoveSpellCooldown(GetSpellInfo()->Id, true);
    }

    void Register() override
    {
        AfterHit += SpellHitFn(spell_temucraft_lights_vigil::HandleHit);
        AfterCast += SpellCastFn(spell_temucraft_lights_vigil::HandleAfterCast);
    }

    bool _reset = false;
};

// Unsealed Wrath: unleash the active seal's Judgement damage without the Judgement itself
class spell_temucraft_unsealed_wrath : public SpellScript
{
    PrepareSpellScript(spell_temucraft_unsealed_wrath);

    void HandleScript(SpellEffIndex /*effIndex*/)
    {
        Unit* caster = GetCaster();
        Unit* target = GetHitUnit();
        if (!target)
            return;
        bool sealed = false;
        uint32 damageSpell = SPELL_JUDGEMENT_DAMAGE;
        for (AuraEffect const* effect : caster->GetAuraEffectsByType(SPELL_AURA_DUMMY))
        {
            if (effect->GetSpellInfo()->GetSpellSpecific() != SPELL_SPECIFIC_SEAL)
                continue;
            sealed = true;
            if (effect->GetEffIndex() == EFFECT_2 && sSpellMgr->GetSpellInfo(effect->GetAmount()))
            {
                damageSpell = effect->GetAmount();
                break;
            }
        }
        if (sealed)
            caster->CastSpell(target, damageSpell, true);
    }

    void Register() override
    {
        OnEffectHitTarget += SpellEffectFn(spell_temucraft_unsealed_wrath::HandleScript, EFFECT_0, SPELL_EFFECT_SCRIPT_EFFECT);
    }
};

// Bane of Havoc: one cursed target per warlock
class spell_temucraft_bane_of_havoc : public AuraScript
{
    PrepareAuraScript(spell_temucraft_bane_of_havoc);

    void HandleApply(AuraEffect const* /*aurEff*/, AuraEffectHandleModes /*mode*/)
    {
        Unit* caster = GetCaster();
        if (!caster)
            return;
        ObjectGuid& current = HavocTargets[caster->GetGUID()];
        if (current && current != GetTarget()->GetGUID())
            if (Unit* old = ObjectAccessor::GetUnit(*caster, current))
                old->RemoveAurasDueToSpell(SPELL_BANE_OF_HAVOC, caster->GetGUID());
        current = GetTarget()->GetGUID();
    }

    void HandleRemove(AuraEffect const* /*aurEff*/, AuraEffectHandleModes /*mode*/)
    {
        auto itr = HavocTargets.find(GetCasterGUID());
        if (itr != HavocTargets.end() && itr->second == GetTarget()->GetGUID())
            HavocTargets.erase(itr);
    }

    void Register() override
    {
        AfterEffectApply += AuraEffectApplyFn(spell_temucraft_bane_of_havoc::HandleApply, EFFECT_0, SPELL_AURA_ANY, AURA_EFFECT_HANDLE_REAL);
        AfterEffectRemove += AuraEffectRemoveFn(spell_temucraft_bane_of_havoc::HandleRemove, EFFECT_0, SPELL_AURA_ANY, AURA_EFFECT_HANDLE_REAL);
    }
};

// Demonic Energies: Life Tap also restores 10% (rank 2: 20%) of the pet's mana
class spell_temucraft_demonic_energies_tap : public SpellScript
{
    PrepareSpellScript(spell_temucraft_demonic_energies_tap);

    void HandleAfterCast()
    {
        Player* player = GetCaster()->ToPlayer();
        if (!player)
            return;
        int32 rank = TalentRank(player, SPELLS_DEMONIC_ENERGIES, 2);
        Pet* pet = player->GetPet();
        if (rank && pet && pet->IsAlive() && pet->GetMaxPower(POWER_MANA))
            pet->ModifyPower(POWER_MANA, int32(pet->GetMaxPower(POWER_MANA) * talents.energiesPetMana * rank));
    }

    void Register() override
    {
        AfterCast += SpellCastFn(spell_temucraft_demonic_energies_tap::HandleAfterCast);
    }
};

// Bane of Havoc splash, Demonic Energies pet heal, Demonic Brand pet bonus
class TemucraftTalents_Unit : public UnitScript
{
public:
    TemucraftTalents_Unit() : UnitScript("TemucraftTalents_Unit", true,
        { UNITHOOK_ON_DAMAGE, UNITHOOK_MODIFY_MELEE_DAMAGE, UNITHOOK_MODIFY_SPELL_DAMAGE_TAKEN }) { }

    void OnDamage(Unit* attacker, Unit* victim, uint32& damage) override
    {
        if (_busy || !attacker || !victim || attacker == victim || !damage)
            return;
        Player* player = attacker->ToPlayer();
        if (!player || player->getClass() != CLASS_WARLOCK)
            return;
        _busy = true;
        auto itr = HavocTargets.find(player->GetGUID());
        if (itr != HavocTargets.end() && itr->second != victim->GetGUID())
        {
            Unit* cursed = ObjectAccessor::GetUnit(*player, itr->second);
            if (cursed && cursed->IsAlive() && cursed->IsInMap(player) && cursed->GetDistance(player) <= talents.havocRange)
            {
                int32 splash = int32(damage * talents.havocSplash);
                if (splash > 0)
                    player->CastCustomSpell(cursed, SPELL_BANE_OF_HAVOC_DAMAGE, &splash, nullptr, nullptr, true);
            }
        }
        if (int32 rank = TalentRank(player, SPELLS_DEMONIC_ENERGIES, 2))
        {
            Pet* pet = player->GetPet();
            if (pet && pet != victim && pet->IsAlive() && !pet->IsFullHealth())
            {
                int32 heal = int32(damage * talents.energiesPetHeal * rank);
                if (heal > 0)
                    player->CastCustomSpell(pet, SPELL_DEMONIC_ENERGIES_HEAL, &heal, nullptr, nullptr, true);
            }
        }
        _busy = false;
    }

    void ModifyMeleeDamage(Unit* target, Unit* attacker, uint32& damage) override
    {
        if (int32 pct = Brand(target, attacker))
            damage += damage * pct / 100;
    }

    void ModifySpellDamageTaken(Unit* target, Unit* attacker, int32& damage, SpellInfo const* /*spellInfo*/) override
    {
        if (int32 pct = Brand(target, attacker))
            damage += damage * pct / 100;
    }

private:
    bool _busy = false;

    static int32 Brand(Unit* target, Unit* attacker)
    {
        if (!target || !attacker || !attacker->IsPet())
            return 0;
        Unit* owner = attacker->GetOwner();
        if (!owner)
            return 0;
        for (size_t i = 3; i > 0; --i)
            if (Aura* aura = target->GetAura(SPELLS_DEMONIC_BRAND[i - 1], owner->GetGUID()))
            {
                aura->DropCharge();
                return int32(i) * talents.brandPerRank;
            }
        return 0;
    }
};

// Lingering Rage: out of combat, rage decay waits 2 sec per rank
class TemucraftTalents_Rage : public PlayerScript
{
public:
    TemucraftTalents_Rage() : PlayerScript("TemucraftTalents_Rage", { PLAYERHOOK_ON_UPDATE }) { }

    void OnPlayerUpdate(Player* player, uint32 /*diff*/) override
    {
        if (player->getClass() != CLASS_WARRIOR && player->getClass() != CLASS_DRUID)
            return;
        State& state = _states[player->GetGUID().GetCounter()];
        uint32 rage = player->GetPower(POWER_RAGE);
        uint32 now = GameTime::GetGameTimeMS().count();
        if (player->IsInCombat())
        {
            state.leftCombat = now;
            state.rage = rage;
            return;
        }
        int32 rank = TalentRank(player, SPELLS_LINGERING_RAGE, 5);
        // only undo the natural decay (2 rage a tick), never rage spent on abilities
        if (rank && now - state.leftCombat < uint32(rank) * talents.lingeringRageMs && rage < state.rage && state.rage - rage <= 20)
            player->SetPower(POWER_RAGE, state.rage);
        else
            state.rage = rage;
    }

private:
    struct State
    {
        uint32 leftCombat = 0;
        uint32 rage = 0;
    };
    Temucraft::LockedMap<ObjectGuid::LowType, State> _states;
};

class TemucraftTalents_World : public WorldScript
{
public:
    TemucraftTalents_World() : WorldScript("TemucraftTalents_World", { WORLDHOOK_ON_AFTER_CONFIG_LOAD }) { }

    void OnAfterConfigLoad(bool /*reload*/) override
    {
        talents.bloomExpire = sConfigMgr->GetOption<float>("Temucraft.Talents.Bloom.SpiritPercent", 100.0f) / 100.0f;
        talents.bloomDispel = sConfigMgr->GetOption<float>("Temucraft.Talents.Bloom.DispelledSpiritPercent", 50.0f) / 100.0f;
        talents.spearingMultiplier = sConfigMgr->GetOption<int32>("Temucraft.Talents.SpearingStrike.Multiplier", 2);
        talents.arcaneWrathMana = sConfigMgr->GetOption<float>("Temucraft.Talents.ArcaneWrath.ManaPercent", 5.0f) / 100.0f;
        talents.vigilRange = sConfigMgr->GetOption<float>("Temucraft.Talents.LightsVigil.Range", 30.0f);
        talents.energiesPetMana = sConfigMgr->GetOption<float>("Temucraft.Talents.DemonicEnergies.PetManaPercent", 10.0f) / 100.0f;
        talents.energiesPetHeal = sConfigMgr->GetOption<float>("Temucraft.Talents.DemonicEnergies.PetHealPercent", 4.0f) / 100.0f;
        talents.havocRange = sConfigMgr->GetOption<float>("Temucraft.Talents.BaneOfHavoc.Range", 60.0f);
        talents.havocSplash = sConfigMgr->GetOption<float>("Temucraft.Talents.BaneOfHavoc.SplashPercent", 15.0f) / 100.0f;
        talents.brandPerRank = sConfigMgr->GetOption<int32>("Temucraft.Talents.DemonicBrand.PercentPerRank", 10);
        talents.lingeringRageMs = sConfigMgr->GetOption<uint32>("Temucraft.Talents.LingeringRage.SecondsPerRank", 2) * IN_MILLISECONDS;
        talents.graveSkipsCrowdControl = sConfigMgr->GetOption<bool>("Temucraft.Talents.TouchOfTheGrave.SkipCrowdControl", true);
        talents.oneRollPerWave = sConfigMgr->GetOption<bool>("Temucraft.Talents.OneProcRollPerWave", true);
        talents.hawkApPercent = std::max(0.0f, sConfigMgr->GetOption<float>("Temucraft.Talents.SummonHawk.AttackPowerPercent", 40.0f)) / 100.0f;
        talents.hawkDamagePerLevel = std::max(0.0f, sConfigMgr->GetOption<float>("Temucraft.Talents.SummonHawk.DamagePerLevel", 1.5f));
    }
};

// ---- class fixes (2026-12-03) --------------------------------------------------------------------
namespace
{
    constexpr uint32 SPELL_HEATING_UP_BUFF = 95144;   // -25% Pyroblast cast time a stack, 3 stacks
    constexpr uint32 SPELL_SUMMON_HAWK = 95235;
    constexpr uint32 NPC_TALENT_HAWK = 601990;
    constexpr uint32 SPELL_OATH_OF_LIGHT = 95236;
    constexpr uint32 SPELL_DISMISS_PET = 2641;
    constexpr int32 SUMMON_PROPERTIES_GUARDIAN = 61;   // ally guardian (Feral Spirit's): not the hunter's pet slot

    // Mechanics of crowd control that damage breaks (or that ends after some damage, like roots and fear)
    constexpr uint64 BREAKABLE_CC_MECHANICS = (1ULL << MECHANIC_DISORIENTED) | (1ULL << MECHANIC_FEAR) |
        (1ULL << MECHANIC_ROOT) | (1ULL << MECHANIC_SLEEP) | (1ULL << MECHANIC_FREEZE) | (1ULL << MECHANIC_KNOCKOUT) |
        (1ULL << MECHANIC_POLYMORPH) | (1ULL << MECHANIC_SHACKLE) | (1ULL << MECHANIC_SAPPED) | (1ULL << MECHANIC_TURN);

    // The talent spell data changes are read straight from the config: spells load before the world scripts'
    // config hook runs on some setups. A restart applies a changed value.
    void TuneTalentSpell(SpellInfo* spell)
    {
        switch (spell->Id)
        {
            case SPELL_HEATING_UP_BUFF:
                // one charge: the first Pyroblast that uses the cast time bonus uses up the buff (all stacks)
                if (sConfigMgr->GetOption<bool>("Temucraft.Talents.HeatingUp.UsedByPyroblast", true))
                    spell->ProcCharges = 1;
                break;
            case SPELL_SUMMON_HAWK:
                // The spell's summon properties were the "pet" kind: the hawk took the hunter's pet slot and sent the
                // real pet away. As an ally guardian it fights beside the pet.
                // It also had "dismiss the pet first" (attribute 0x1), which sent the pet away at every cast.
                if (sConfigMgr->GetOption<bool>("Temucraft.Talents.SummonHawk.Fixes", true))
                {
                    spell->AttributesEx &= ~SPELL_ATTR1_DISMISS_PET_FIRST;
                    for (SpellEffectInfo& effect : spell->_GetEffects())
                        if (effect.Effect == SPELL_EFFECT_SUMMON && effect.MiscValue == int32(NPC_TALENT_HAWK))
                        {
                            effect.MiscValueB = SUMMON_PROPERTIES_GUARDIAN;
                            effect.BasePoints = 0;   // the effect value is the number of hawks for these properties: 1
                        }
                }
                break;
            case SPELL_OATH_OF_LIGHT:
            {
                uint32 const minutes = sConfigMgr->GetOption<uint32>("Temucraft.Talents.OathOfLight.Minutes", 60);
                if (!minutes)
                    break;
                int32 const ms = int32(minutes * MINUTE * IN_MILLISECONDS);
                for (uint32 i = 0; i < sSpellDurationStore.GetNumRows(); ++i)
                    if (SpellDurationEntry const* d = sSpellDurationStore.LookupEntry(i))
                        if (d->Duration[0] == ms && d->Duration[2] == ms)
                        {
                            spell->DurationEntry = d;
                            break;
                        }
                break;
            }
            default:
                break;
        }
    }
}

class TemucraftTalents_SpellData : public GlobalScript
{
public:
    TemucraftTalents_SpellData() : GlobalScript("TemucraftTalents_SpellData", { GLOBALHOOK_ON_LOAD_SPELL_CUSTOM_ATTR }) { }

    void OnLoadSpellCustomAttr(SpellInfo* spell) override
    {
        TuneTalentSpell(spell);
    }
};

// Touch of the Grave (95148): no drain on a target held by crowd control that damage would break (Polymorph, Sap,
// Fear, Hex, Freezing Trap, Repentance, Blind, roots...).
class spell_temucraft_touch_of_the_grave : public AuraScript
{
    PrepareAuraScript(spell_temucraft_touch_of_the_grave);

    bool CheckProc(ProcEventInfo& eventInfo)
    {
        if (!talents.graveSkipsCrowdControl)
            return true;
        Unit* target = eventInfo.GetActionTarget();
        if (!target)
            return true;
        if (target->HasAuraWithMechanic(BREAKABLE_CC_MECHANICS))
            return false;
        for (auto const& [id, app] : target->GetAppliedAuras())
            if (!app->IsPositive() && (app->GetBase()->GetSpellInfo()->AuraInterruptFlags & AURA_INTERRUPT_FLAG_TAKE_DAMAGE))
                return false;
        return true;
    }

    void Register() override
    {
        DoCheckProc += AuraCheckProcFn(spell_temucraft_touch_of_the_grave::CheckProc);
    }
};

// One proc roll per wave: an AoE spell (Blizzard tick, Arcane Explosion, Flamestrike, Hurricane...) that hits 20
// targets rolls once, not 20 times, and Arcane Missiles rolls once per cast, not once per missile. On Fingers of Frost,
// Arcane Concentration, Brain Freeze and Omen of Clarity (spell_script_names).
class spell_temucraft_one_roll_per_wave : public AuraScript
{
    PrepareAuraScript(spell_temucraft_one_roll_per_wave);

    bool CheckProc(ProcEventInfo& eventInfo)
    {
        if (!talents.oneRollPerWave)
            return true;
        Unit* actor = eventInfo.GetActor();
        Spell const* procSpell = eventInfo.GetProcSpell();
        if (!actor || !procSpell)
            return true;   // melee swings and the like: as before

        // A single-target missile from a channel (Arcane Missiles): one roll for the whole channel.
        if (SpellInfo const* channel = procSpell->GetTriggeredByAuraSpellInfo())
            if (channel->IsChanneled() && !procSpell->GetSpellInfo()->IsAffectingArea())
                if (Aura const* aura = actor->GetAura(channel->Id, actor->GetGUID()))
                {
                    int32 const left = aura->GetDuration();
                    bool const same = aura == _channel && left <= _channelLeft;
                    _channel = aura;
                    _channelLeft = left;
                    return !same;
                }

        // Everything that lands in the same server update is one wave.
        uint64 const now = uint64(GameTime::GetGameTimeMS().count());
        if (_rolled && now == _waveTime)
            return false;
        _rolled = true;
        _waveTime = now;
        return true;
    }

    void Register() override
    {
        DoCheckProc += AuraCheckProcFn(spell_temucraft_one_roll_per_wave::CheckProc);
    }

private:
    bool _rolled = false;
    uint64 _waveTime = 0;
    Aura const* _channel = nullptr;
    int32 _channelLeft = 0;
};

// Summon Hawk's hawk (creature 601990): attacks the hunter's target whatever the pet's stance, picks up the hunter's
// target when idle, follows the hunter otherwise. Only one hawk per hunter. Its damage follows the hunter's ranged
// attack power: Temucraft.Talents.SummonHawk.* (weapon damage per level and a share of the hunter's attack power).
struct npc_temucraft_hawk : public ScriptedAI
{
    npc_temucraft_hawk(Creature* creature) : ScriptedAI(creature) { }

    void IsSummonedBy(WorldObject* summoner) override
    {
        Unit* owner = summoner ? summoner->ToUnit() : nullptr;
        if (!owner)
            return;
        me->SetReactState(REACT_AGGRESSIVE);

        std::list<Creature*> hawks;
        owner->GetAllMinionsByEntry(hawks, me->GetEntry());
        for (Creature* hawk : hawks)
            if (hawk != me)
                if (TempSummon* summon = hawk->ToTempSummon())
                    summon->UnSummon();

        // damage: weapon 75%-125% of DamagePerLevel x level, plus AttackPowerPercent of the hunter's ranged attack power
        float const level = float(me->GetLevel());
        me->SetAttackTime(BASE_ATTACK, BASE_ATTACK_TIME);
        me->SetBaseWeaponDamage(BASE_ATTACK, MINDAMAGE, level * talents.hawkDamagePerLevel * 0.75f);
        me->SetBaseWeaponDamage(BASE_ATTACK, MAXDAMAGE, level * talents.hawkDamagePerLevel * 1.25f);
        me->SetStatFlatModifier(UNIT_MOD_ATTACK_POWER, TOTAL_VALUE, owner->GetTotalAttackPowerValue(RANGED_ATTACK) * talents.hawkApPercent);
        me->UpdateAttackPowerAndDamage();

        if (Unit* target = OwnerTarget(owner))
            AttackStart(target);
    }

    // it only fights what the hunter fights: no pulling of creatures it passes
    void MoveInLineOfSight(Unit* /*who*/) override { }

    void EnterEvadeMode(EvadeReason /*why*/) override
    {
        // never run home like a wild creature: back to the hunter
        me->AttackStop();
        me->CombatStop(true);
        if (Unit* owner = me->GetOwner())
            me->GetMotionMaster()->MoveFollow(owner, PET_FOLLOW_DIST, PET_FOLLOW_ANGLE);
    }

    void UpdateAI(uint32 diff) override
    {
        Unit* owner = me->GetOwner();
        if (!owner || !owner->IsAlive())
        {
            if (TempSummon* summon = me->ToTempSummon())
                summon->UnSummon();
            return;
        }

        if (_checkTimer <= diff)
        {
            _checkTimer = 500;
            Unit* victim = me->GetVictim();
            if (!victim || !victim->IsAlive() || !me->IsValidAttackTarget(victim))
            {
                if (Unit* target = OwnerTarget(owner))
                    AttackStart(target);
                else if (victim || me->GetMotionMaster()->GetCurrentMovementGeneratorType() != FOLLOW_MOTION_TYPE)
                    EnterEvadeMode(EVADE_REASON_NO_HOSTILES);
            }
        }
        else
            _checkTimer -= diff;

        if (me->GetVictim())
            DoMeleeAttackIfReady();
    }

private:
    uint32 _checkTimer = 500;

    Unit* OwnerTarget(Unit* owner) const
    {
        Unit* target = owner->GetVictim();
        if (!target)
            if (Player* player = owner->ToPlayer())
                target = player->GetSelectedUnit();
        if (target && target->IsAlive() && target != me && owner->IsValidAttackTarget(target) && me->IsValidAttackTarget(target))
            return target;
        return nullptr;
    }
};

// Dismiss Pet also sends Summon Hawk's hawk away
class TemucraftTalents_DismissHawk : public PlayerScript
{
public:
    TemucraftTalents_DismissHawk() : PlayerScript("TemucraftTalents_DismissHawk", { PLAYERHOOK_ON_SPELL_CAST }) { }

    void OnPlayerSpellCast(Player* player, Spell* spell, bool /*skipCheck*/) override
    {
        if (!player || !spell || spell->GetSpellInfo()->Id != SPELL_DISMISS_PET || player->getClass() != CLASS_HUNTER)
            return;
        std::list<Creature*> hawks;
        player->GetAllMinionsByEntry(hawks, NPC_TALENT_HAWK);
        for (Creature* hawk : hawks)
            if (TempSummon* summon = hawk->ToTempSummon())
                summon->UnSummon();
    }
};

void AddTemucraftTalentsScripts()
{
    new TemucraftTalents_World();
    new TemucraftTalents_Player();
    RegisterSpellScript(spell_temucraft_bloom);
    RegisterSpellScript(spell_temucraft_templars_bulwark);
    new TemucraftTalents_Unit();
    new TemucraftTalents_Rage();
    RegisterSpellScript(spell_temucraft_predatory_discipline);
    RegisterSpellScript(spell_temucraft_spearing_strike);
    RegisterSpellScript(spell_temucraft_arcane_wrath);
    RegisterSpellScript(spell_temucraft_lights_vigil);
    RegisterSpellScript(spell_temucraft_unsealed_wrath);
    RegisterSpellScript(spell_temucraft_bane_of_havoc);
    RegisterSpellScript(spell_temucraft_demonic_energies_tap);
    new TemucraftTalents_SpellData();
    RegisterSpellScript(spell_temucraft_touch_of_the_grave);
    RegisterSpellScript(spell_temucraft_one_roll_per_wave);
    RegisterCreatureAI(npc_temucraft_hawk);
    new TemucraftTalents_DismissHawk();
}
