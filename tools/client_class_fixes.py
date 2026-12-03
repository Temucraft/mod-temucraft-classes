#!/usr/bin/env python3
"""Puts the class fixes of 2026-12-03 into a client Spell.dbc (the same as the server makes at startup):

- Druid utility in forms (TemucraftClassTweaks.cpp, Temucraft.ClassTweaks.DruidFormUtility): Innervate, Remove Curse,
  Abolish Poison, Cure Poison, Mark of the Wild, Gift of the Wild and Thorns (all ranks) castable in Cat, Bear, Dire Bear
  and Travel Form; Nature's Grasp also in Travel Form. Stances gets the form bits, StancesNot loses them, AttributesEx2
  gets "also without a form" (0x80000) and Attributes loses "not while shapeshifted" (0x10000). Without this the client
  greys the buttons in form and shifts out before casting.
- Druid forms part B (Temucraft.ClassTweaks.DruidMoonfireInBear / DruidMoonkinHeals): Moonfire in Bear and Dire Bear
  Form (Stances + attributes as above), and Healing Touch, Regrowth, Rejuvenation, Nourish, Lifebloom and Rebirth in
  Moonkin Form (the Moonkin bit taken out of StancesNot).
- Oath of Light (95236, TemucraftTalents.cpp, Temucraft.Talents.OathOfLight.Minutes): 60 minutes (SpellDuration 42) and
  its tooltip says so.
- Consumables (TemucraftClassFixes.cpp, Temucraft.ClassTweaks.Consumables.Percent): food, drink, bandage and healing /
  mana potion amounts +25%, so their tooltips show what they restore. Needs --reference <server Spell.dbc> (unchanged
  values, _dev/reference/Spell.dbc): the new values are made from it, so a second run doesn't add 25% again.

usage: client_class_fixes.py <Spell.dbc> [oath_minutes] [--reference <server Spell.dbc>] [--consumables <percent>]

Spell.dbc is the client's (in the Temucraft release: patch-T.MPQ, PTR first); it is changed in place, pack it back into
the MPQ afterwards. Running it again is safe. oath_minutes is 60 (the config default); other values need a matching
SpellDuration.dbc row (DURATION_INDEX below)."""
import math, re, struct, sys

ATTR0, ATTR2, STANCES, STANCES_NOT, DURATION, DESC = 4, 6, 12, 14, 40, 170   # Spell.dbc 3.3.5 field numbers
NOT_SHAPESHIFTED, ALLOW_WHILE_NOT_SHAPESHIFTED = 0x10000, 0x80000
CAT, TRAVEL, BEAR, DIRE_BEAR = 0x1, 0x4, 0x10, 0x80

FORM_UTILITY = [29166,                                                   # Innervate
                2782, 2893, 8946,                                        # Remove Curse, Abolish Poison, Cure Poison
                1126, 5232, 6756, 5234, 8907, 9884, 9885, 26990, 48469,  # Mark of the Wild 1-9
                21849, 21850, 26991, 48470,                              # Gift of the Wild 1-4
                467, 782, 1075, 8914, 9756, 9910, 26992, 53307]          # Thorns 1-8
TRAVEL_UTILITY = [16689, 16810, 16811, 16812, 16813, 17329, 27009, 53312]  # Nature's Grasp 1-8
MOONKIN = 0x40000000
MOONFIRE = [8921, 8924, 8925, 8926, 8927, 8928, 8929, 9833, 9834, 9835, 26987, 26988, 48462, 48463]
MOONKIN_HEALS = [5185, 5186, 5187, 5188, 5189, 6778, 8903, 9758, 9888, 9889, 25297, 26978, 26979, 48377, 48378,  # Healing Touch
                 8936, 8938, 8939, 8940, 8941, 9750, 9856, 9857, 9858, 26980, 48442, 48443,              # Regrowth
                 774, 1058, 1430, 2090, 2091, 3627, 8910, 9839, 9840, 9841, 25299, 26981, 26982, 48440, 48441,  # Rejuvenation
                 50464, 33763, 48450, 48451,                                                          # Nourish, Lifebloom
                 20484, 20739, 20742, 20747, 20748, 26994, 48477]                                     # Rebirth

CATEGORY, MECHANIC, AURA_INTERRUPT, EFFECT, DIE_SIDES, BASE_POINTS, AURA, MISC, FAMILY = 1, 3, 32, 71, 74, 80, 95, 110, 208
NOT_SEATED, MECHANIC_BANDAGE, FAMILY_POTION, POTION_CATEGORY = 0x40000, 16, 13, 4
FOOD_AURAS = {84, 85, 20, 21, 226}       # regen, power regen, obs mod health / power, periodic dummy (drinks)

OATH_OF_LIGHT = 95236
DURATION_INDEX = {60: 42, 5: 5}          # SpellDuration.dbc rows (3.3.5): 42 = 3600000 ms, 5 = 300000 ms


def consumable_effect(r, e):
    """the same choice as IsConsumableAmount() in TemucraftClassFixes.cpp"""
    effect, aura = r[EFFECT + e], r[AURA + e]
    if r[FAMILY] == 0 and r[AURA_INTERRUPT] & NOT_SEATED:
        return effect == 6 and aura in FOOD_AURAS
    if r[MECHANIC] == MECHANIC_BANDAGE and effect == 6 and aura == 8:
        return True
    if r[FAMILY] == FAMILY_POTION and r[CATEGORY] == POTION_CATEGORY:
        return effect == 10 or (effect == 30 and r[MISC + e] == 0)
    return False


def signed(v):
    return v - (1 << 32) if v >= 1 << 31 else v


def lround(x):
    return int(math.floor(abs(x) + 0.5)) * (1 if x >= 0 else -1)


def main():
    args = sys.argv[1:]
    reference, percent = None, 25.0
    if '--reference' in args:
        i = args.index('--reference')
        reference = args[i + 1]
        del args[i:i + 2]
    if '--consumables' in args:
        i = args.index('--consumables')
        percent = float(args[i + 1])
        del args[i:i + 2]
    if not args:
        raise SystemExit(__doc__)
    path = args[0]
    minutes = int(args[1]) if len(args) > 1 else 60
    if minutes not in DURATION_INDEX:
        raise SystemExit('no SpellDuration row known for %d minutes' % minutes)
    d = bytearray(open(path, 'rb').read())
    assert d[:4] == b'WDBC'
    n, f, rs, ss = struct.unpack_from('<4I', d, 4)
    strings = bytearray(d[20 + n * rs:])

    def text(o):
        return strings[o:strings.index(b'\0', o)].decode('utf-8')

    def add(t):
        raw = t.encode('utf-8') + b'\0'
        at = strings.find(b'\0' + raw)
        if at >= 0:
            return at + 1
        at = len(strings)
        strings.extend(raw)
        return at

    forms = {i: CAT | TRAVEL | BEAR | DIRE_BEAR for i in FORM_UTILITY}
    forms.update({i: TRAVEL for i in TRAVEL_UTILITY})
    forms.update({i: BEAR | DIRE_BEAR for i in MOONFIRE})
    done = set()
    for i in range(n):
        o = 20 + i * rs
        sid = struct.unpack_from('<I', d, o)[0]
        if sid in forms:
            r = list(struct.unpack_from('<%dI' % f, d, o))
            r[STANCES] |= forms[sid]
            r[STANCES_NOT] &= ~forms[sid] & 0xFFFFFFFF
            r[ATTR2] |= ALLOW_WHILE_NOT_SHAPESHIFTED
            r[ATTR0] &= ~NOT_SHAPESHIFTED & 0xFFFFFFFF
            for k in (ATTR0, ATTR2, STANCES, STANCES_NOT):
                struct.pack_into('<I', d, o + k * 4, r[k])
            done.add(sid)
        elif sid in MOONKIN_HEALS:
            o2 = o + STANCES_NOT * 4
            struct.pack_into('<I', d, o2, struct.unpack_from('<I', d, o2)[0] & ~MOONKIN & 0xFFFFFFFF)
            done.add(sid)
        elif sid == OATH_OF_LIGHT:
            struct.pack_into('<I', d, o + DURATION * 4, DURATION_INDEX[minutes])
            desc = text(struct.unpack_from('<I', d, o + DESC * 4)[0])
            new = re.sub(r'for \d+ min', 'for %d min' % minutes, desc, count=1)
            struct.pack_into('<I', d, o + DESC * 4, add(new))
            done.add(sid)
    scaled = 0
    if reference and percent:
        ref = bytearray(open(reference, 'rb').read())
        rn, rf, rrs, _ = struct.unpack_from('<4I', ref, 4)
        refrows = {struct.unpack_from('<I', ref, 20 + i * rrs)[0]: 20 + i * rrs for i in range(rn)}
        for i in range(n):
            o = 20 + i * rs
            sid = struct.unpack_from('<I', d, o)[0]
            if sid not in refrows:
                continue
            base = list(struct.unpack_from('<%dI' % rf, ref, refrows[sid]))
            changed = False
            for e in range(3):
                bp, die = signed(base[BASE_POINTS + e]), signed(base[DIE_SIDES + e])
                if bp + die > 0 and consumable_effect(base, e):
                    struct.pack_into('<i', d, o + (BASE_POINTS + e) * 4, lround(bp * (1 + percent / 100.0)))
                    struct.pack_into('<i', d, o + (DIE_SIDES + e) * 4, lround(die * (1 + percent / 100.0)))
                    changed = True
            scaled += changed
    out = d[:20 + n * rs] + strings
    struct.pack_into('<I', out, 16, len(strings))
    open(path, 'wb').write(out)
    missing = sorted((set(forms) | set(MOONKIN_HEALS) | {OATH_OF_LIGHT}) - done)
    if reference:
        print('consumables: %d rows at +%g%%' % (scaled, percent))
    print('changed %d rows' % len(done) + ('; not in this Spell.dbc: %s' % missing if missing else ''))


if __name__ == '__main__':
    main()
