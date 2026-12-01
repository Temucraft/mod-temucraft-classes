#!/usr/bin/env python3
"""Early spells (rank A, approved 2026-11-26): writes the world SQL of mod-temucraft-classes from the approved proposal.

Run:  python3 tools/build_early_spells.py [--proposal DIR] [--out DIR]
Reads the proposal CSVs (early-spells-335.csv, quest-spells-335.csv) and its build_schedule.py (for the SQL reader),
by default in "<project>/_tools/early-spells-2026-11-26", plus the stock world SQL in "1) Source/data/sql/base/db_world".
Writes data/sql/db-world/base/mod_temucraft_early_spells.sql and data/sql/optional/mod_temucraft_early_spells_revert.sql
and prints a summary. It changes nothing else.
"""
import argparse, csv, os, sys
from collections import defaultdict

HERE = os.path.dirname(os.path.abspath(__file__))
MODULE = os.path.normpath(os.path.join(HERE, '..'))
ROOT = os.path.normpath(os.path.join(MODULE, '..', '..', '..'))

CLASS_ID = {'Warrior': 1, 'Paladin': 2, 'Hunter': 3, 'Rogue': 4, 'Priest': 5, 'Shaman': 7, 'Mage': 8, 'Warlock': 9, 'Druid': 11}
# a spell only the main class trainer list of each class teaches (not the starting area lists): new rows go there
MARKER = {1: 284, 2: 633, 3: 136, 4: 408, 5: 139, 7: 131, 8: 10, 9: 126, 11: 99}
ADDED_BUILD = -1812   # VerifiedBuild of the trainer rows this file adds (the revert file deletes them)
# spells whose trainer level another mod-temucraft-classes file sets (changed there, not here)
MODULE_SET = {55001: 'Parachute', 36936: 'Totemic Recall', 6544: 'Heroic Leap', 73981: 'Redirect', 96073: 'Rune of Power',
              96074: 'Call of the Pack'}
# quest spells that need no trainer row and no quest skip
SKIP_TOTEMS = {8071, 3599, 5394}      # the quests also give the totem item the spell needs
HUNTER_GIVEN = {883, 2641, 6991, 982}
EPIC_MOUNTS = (23214, 34767, 23161)    # Charger, Summon Charger, Dreadsteed: no Journeyman Riding needed
MODULE_STARTER = {36936: (7, 5)}       # Totemic Recall: 10 -> 5 in mod_temucraft_class_tweaks.sql (Parachute is on every list)  # given with the starting pet (TemucraftStartingPetGrant.cpp)


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--proposal', default=os.path.join(ROOT, '_tools', 'early-spells-2026-11-26'))
    ap.add_argument('--base', default=os.path.join(ROOT, '1) Source', 'data', 'sql', 'base', 'db_world'))
    ap.add_argument('--out', default=os.path.join(MODULE, 'data', 'sql'))
    a = ap.parse_args()
    sys.path.insert(0, a.proposal)
    from build_schedule import sql_rows   # noqa: E402

    def base(n, t):
        return list(sql_rows(os.path.join(a.base, n), t))

    trainers = {r[0]: (r[1], r[2]) for r in base('trainer.sql', 'trainer')}
    class_tr = {t: req for t, (typ, req) in trainers.items() if typ == 0}
    ts = base('trainer_spell.sql', 'trainer_spell')
    stock = {}                       # (class, spell) -> stock level (one level per class: checked)
    req = defaultdict(set)           # (class, spell) -> spells it needs (ReqAbility)
    teaches = defaultdict(set)       # class -> spells its trainers list
    for t, sp, cost, sk, skr, a1, a2, a3, lvl, vb in ts:
        if t not in class_tr:
            continue
        c = class_tr[t]
        if (c, sp) in stock and stock[(c, sp)] != lvl:
            sys.exit(f'class {c} spell {sp}: more than one stock level')
        stock[(c, sp)] = lvl
        teaches[c].add(sp)
        req[(c, sp)] |= {x for x in (a1, a2, a3) if x}
    lists, max_lvl = defaultdict(set), defaultdict(int)
    for r in ts:
        lists[r[0]].add(r[1])
        max_lvl[r[0]] = max(max_lvl[r[0]], r[8])
    starter_rows = {}
    spell_req = defaultdict(set)
    for r in base('spell_required.sql', 'spell_required'):
        spell_req[r[0]].add(r[1])
    first_of, rank_of, chain = {}, {}, defaultdict(dict)
    for r in base('spell_ranks.sql', 'spell_ranks'):
        first_of[r[1]], rank_of[r[1]] = r[0], r[2]
        chain[r[0]][r[2]] = r[1]

    rows = list(csv.DictReader(open(os.path.join(a.proposal, 'early-spells-335.csv'), encoding='utf-8')))
    qrows = list(csv.DictReader(open(os.path.join(a.proposal, 'quest-spells-335.csv'), encoding='utf-8')))

    new, cur, name = {}, {}, {}
    problems = []
    for x in rows:
        if x['Source'] != 'trainer':
            continue
        c, s = CLASS_ID[x['Class']], int(x['SpellId'])
        name[(c, s)] = x['Spell'] + (f' {x["Rank"]}' if x['Rank'] else '')
        if s in MODULE_SET:
            continue
        L = int(x['Current level'])
        if stock.get((c, s)) != L and not (L == 1 and stock.get((c, s)) == 0):
            problems.append(f'{x["Class"]} {name[(c, s)]} ({s}): CSV level {L}, base trainer_spell {stock.get((c, s))}')
            continue
        cur[(c, s)] = stock[(c, s)]
        new[(c, s)] = int(x['Proposed level']) if x['Kind'] == 'new spell' else int(x['Proposed rank level'])

    # the level each quest spell now comes at (for dependencies); spells a trainer spell teaches by a learn effect
    # come with it
    qlevel = {}
    for q in qrows:
        c, s = CLASS_ID[q['Class']], int(q['SpellId'])
        qlevel[(c, s)] = min(qlevel.get((c, s), 99), int(q['Proposed level']))

    def level_of(c, s):
        if (c, s) in new:
            return new[(c, s)]
        if (c, s) in qlevel:
            return qlevel[(c, s)]
        return None

    # keep the dependency order: never before a spell it needs (ReqAbility, spell_required) or the rank below it
    fixed = []
    for _ in range(20):
        changed = False
        for (c, s), lv in list(new.items()):
            needs = set(req[(c, s)]) | spell_req.get(s, set())
            if s in rank_of and rank_of[s] > 1:
                p = chain[first_of[s]].get(rank_of[s] - 1)
                if p:
                    needs.add(p)
            need_lv = [level_of(c, n) for n in needs if n != s and level_of(c, n) is not None]
            if need_lv and max(need_lv) > lv:
                nl = max(need_lv)
                if nl > cur[(c, s)]:
                    problems.append(f'class {c} spell {s}: needs level {nl}, above stock {cur[(c, s)]}')
                    nl = cur[(c, s)]
                if nl != lv:
                    fixed.append((c, s, lv, nl))
                    new[(c, s)] = nl
                    changed = True
        if not changed:
            break

    # ---------- quest spells ----------
    qt = {r[0]: r for r in base('quest_template.sql', 'quest_template')}
    qa = {r[0]: r for r in base('quest_template_addon.sql', 'quest_template_addon')}
    nexts = defaultdict(set)
    for q, r in qa.items():
        if r[5] and r[5] > 0:
            nexts[r[5]].add(q)

    def prevs(q, seen=None):
        seen = set() if seen is None else seen
        out = set()
        cand = set(nexts.get(q, set()))
        if q in qa and qa[q][4] and qa[q][4] > 0:
            cand.add(qa[q][4])
        for p in cand - seen:
            seen.add(p)
            if p not in qa or not qa[p][2]:
                continue   # only class quests (AllowableClasses set)
            out.add(p)
            out |= prevs(p, seen)
        return out

    quest_target = {}     # quest -> new MinLevel (min over the spells it teaches and the chains it starts)
    sell = {}             # (class, spell) -> (level, price, name)
    skip_map = defaultdict(set)   # spell -> quests (for the quest skip)
    for q in qrows:
        c, s, qid = CLASS_ID[q['Class']], int(q['SpellId']), int(q['Quest'])
        P, L = int(q['Proposed level']), int(q['Min level'])
        if P >= L:
            continue   # above 60, or level 1: not moved
        for x in [qid] + sorted(prevs(qid)):
            if x in qt and qt[x][3] > P:
                quest_target[x] = min(quest_target.get(x, 99), P)
        given = q['Already given another way']
        if s in SKIP_TOTEMS or (c == 3 and s in HUNTER_GIVEN) or 'character creation' in given:
            continue
        skip_map[s].add(qid)
        if not given.startswith('also at the trainer') and not any((c, t) in stock for t in learned_by(s, ts, class_tr, c)):
            sell[(c, s)] = (P, int(q['Price copper']), q['Spell'])

    # ---------- write ----------
    order = sorted(CLASS_ID.items(), key=lambda kv: kv[1])
    cname = {v: k for k, v in CLASS_ID.items()}
    L = []
    w = L.append
    w('-- mod-temucraft-classes: early spells (rank A, approved 2026-11-26). Re-runnable. Built by tools/build_early_spells.py')
    w('-- from _tools/early-spells-2026-11-26 (do not edit by hand: change the tool or the proposal and run it again).')
    w('-- First ranks: levels 1-9 halved (round up), 10 -> 5, 11-30 -> 11-15, 31-60 -> 16-20, above 60 kept. Ranks: the same')
    w('-- below 21; above 20 earlier by as much as rank 1 moved (at most 10 levels), never before the rank below it or a spell')
    w('-- they need. Every change only touches a row still at its stock level, so hand edits made later stay.')
    w('-- The revert file is data/sql/optional/mod_temucraft_early_spells_revert.sql.')
    w('')
    w('-- 1) Class trainer levels (Type 0 trainers of the class).')
    w('DROP TEMPORARY TABLE IF EXISTS `tmp_temucraft_early_spells`;')
    w('CREATE TEMPORARY TABLE `tmp_temucraft_early_spells` (`Class` tinyint unsigned NOT NULL, `SpellId` int unsigned NOT NULL,')
    w('  `StockLevel` tinyint unsigned NOT NULL, `NewLevel` tinyint unsigned NOT NULL, PRIMARY KEY (`Class`, `SpellId`));')
    w('INSERT INTO `tmp_temucraft_early_spells` (`Class`, `SpellId`, `StockLevel`, `NewLevel`) VALUES')
    vals = []
    counts = {}
    for cn, c in order:
        items = sorted([(new[k], k[1]) for k in new if k[0] == c and new[k] != cur[k]], key=lambda t: (t[0], t[1]))
        counts[cn] = (sum(1 for k in new if k[0] == c and new[k] != cur[k] and k in name and not rank_of.get(k[1], 1) > 1),
                      sum(1 for k in new if k[0] == c and new[k] != cur[k] and rank_of.get(k[1], 1) > 1))
        for lv, s in items:
            vals.append((c, s, cur[(c, s)], lv, f'{cn} {name[(c, s)]}'))
    for i, (c, s, o, n_, cm) in enumerate(vals):
        w(f'({c}, {s}, {o}, {n_}){"," if i < len(vals) - 1 else ";"} -- {cm}')
    w('UPDATE `trainer_spell` ts')
    w('JOIN `trainer` t ON t.`Id` = ts.`TrainerId` AND t.`Type` = 0')
    w('JOIN `tmp_temucraft_early_spells` e ON e.`Class` = t.`Requirement` AND e.`SpellId` = ts.`SpellId`')
    w('SET ts.`ReqLevel` = e.`NewLevel`')
    w('WHERE ts.`ReqLevel` = e.`StockLevel`;')
    w('DROP TEMPORARY TABLE `tmp_temucraft_early_spells`;')
    w('')
    w(f'-- 2) Spells only quests taught are also sold at the main class trainer, from the new level (rows marked VerifiedBuild')
    w(f'--    {ADDED_BUILD}). The quests still teach them; learning one at the trainer marks its quests done (TemucraftEarlySpells.cpp).')
    for (c, s), (P, price, nm) in sorted(sell.items()):
        w(f'INSERT IGNORE INTO `trainer_spell` (`TrainerId`, `SpellId`, `MoneyCost`, `ReqSkillLine`, `ReqSkillRank`, `ReqAbility1`, `ReqAbility2`, `ReqAbility3`, `ReqLevel`, `VerifiedBuild`)')
        w(f'SELECT DISTINCT ts.`TrainerId`, {s}, {price}, 0, 0, 0, 0, 0, {P}, {ADDED_BUILD} FROM `trainer_spell` ts JOIN `trainer` t ON t.`Id` = ts.`TrainerId` AND t.`Type` = 0 AND t.`Requirement` = {c} WHERE ts.`SpellId` = {MARKER[c]} AND ts.`VerifiedBuild` <> {ADDED_BUILD}; -- {cname[c]} {nm}')
    w('')
    w('-- 3) Class quests that teach a spell, and the quests before them in the chain, from the new level.')
    qvals = []
    for q in sorted(quest_target):
        P = quest_target[q]
        ql, ml = qt[q][2], qt[q][3]
        qvals.append((q, ml, P, ql, P if ql > P else ql))
    w('DROP TEMPORARY TABLE IF EXISTS `tmp_temucraft_early_quests`;')
    w('CREATE TEMPORARY TABLE `tmp_temucraft_early_quests` (`ID` int unsigned NOT NULL PRIMARY KEY, `StockMin` tinyint unsigned NOT NULL,')
    w('  `NewMin` tinyint unsigned NOT NULL, `StockLevel` smallint NOT NULL, `NewLevel` smallint NOT NULL);')
    w('INSERT INTO `tmp_temucraft_early_quests` (`ID`, `StockMin`, `NewMin`, `StockLevel`, `NewLevel`) VALUES')
    titles = {}
    for q in qrows:
        titles[int(q['Quest'])] = f'{q["Class"]}: {q["Quest title"]}'
    for i, (q, ml, P, ql, nql) in enumerate(qvals):
        w(f'({q}, {ml}, {P}, {ql}, {nql}){"," if i < len(qvals) - 1 else ";"} -- {titles.get(q, "earlier quest in the chain")}')
    w('UPDATE `quest_template` q JOIN `tmp_temucraft_early_quests` e ON e.`ID` = q.`ID` SET q.`MinLevel` = e.`NewMin` WHERE q.`MinLevel` = e.`StockMin`;')
    w('UPDATE `quest_template` q JOIN `tmp_temucraft_early_quests` e ON e.`ID` = q.`ID` SET q.`QuestLevel` = e.`NewLevel` WHERE q.`QuestLevel` = e.`StockLevel` AND e.`NewLevel` <> e.`StockLevel`;')
    w('DROP TEMPORARY TABLE `tmp_temucraft_early_quests`;')
    w('')
    w('-- 4) Spell -> quests that teach it. When a player learns the spell another way (trainer, bots, GM) and has none of')
    w('--    these quests in the log or done, TemucraftEarlySpells.cpp marks the ones of their class and race done, with the')
    w('--    quests before them in the chain, without rewards, so later quests still unlock (Temucraft.Classes.EarlySpells).')
    w('CREATE TABLE IF NOT EXISTS `mod_temucraft_early_spell_quest` (`SpellId` int unsigned NOT NULL, `QuestId` int unsigned NOT NULL,')
    w('  PRIMARY KEY (`SpellId`, `QuestId`)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;')
    w('DELETE FROM `mod_temucraft_early_spell_quest`;')
    w('INSERT INTO `mod_temucraft_early_spell_quest` (`SpellId`, `QuestId`) VALUES')
    pairs = [(s, q) for s in sorted(skip_map) for q in sorted(skip_map[s])]
    sname = {int(q['SpellId']): f'{q["Class"]} {q["Spell"]}' for q in qrows}
    for i, (s, q) in enumerate(pairs):
        w(f'({s}, {q}){"," if i < len(pairs) - 1 else ";"} -- {sname[s]}: {titles[q].split(": ", 1)[1]}')
    w('')
    w('-- 5) Starting area class trainers (the small lists, spells up to level 6) also teach the spells that moved from level')
    w('--    7-10 to 5 or lower, at the main list\'s price and level (copied from it; only while that row is at 5 or lower).')
    w(f'--    Rows marked VerifiedBuild {ADDED_BUILD}.')
    for cn, c in order:
        mains = sorted(t for t in class_tr if class_tr[t] == c and MARKER[c] in lists[t])
        starters = sorted(t for t in class_tr if class_tr[t] == c and MARKER[c] not in lists[t] and max_lvl[t] <= 6)
        moved = sorted(s for (cc, s) in new if cc == c and 7 <= cur[(cc, s)] <= 10 and new[(cc, s)] <= 5)
        moved += sorted(s for (cc, s), v in sell.items() if cc == c and v[0] <= 5)
        moved += [s for s, (cc, lv) in MODULE_STARTER.items() if cc == c]
        if not starters or not moved:
            continue
        starter_rows[cn] = (starters, len(moved))
        for st in starters:
            w(f'INSERT IGNORE INTO `trainer_spell` (`TrainerId`, `SpellId`, `MoneyCost`, `ReqSkillLine`, `ReqSkillRank`, `ReqAbility1`, `ReqAbility2`, `ReqAbility3`, `ReqLevel`, `VerifiedBuild`)')
            w(f'SELECT DISTINCT {st}, ts.`SpellId`, ts.`MoneyCost`, ts.`ReqSkillLine`, ts.`ReqSkillRank`, ts.`ReqAbility1`, ts.`ReqAbility2`, ts.`ReqAbility3`, ts.`ReqLevel`, {ADDED_BUILD}')
            w(f'FROM `trainer_spell` ts JOIN `trainer` t ON t.`Id` = {st} AND t.`Type` = 0 AND t.`Requirement` = {c}')
            w(f'WHERE ts.`TrainerId` IN ({", ".join(map(str, mains))}) AND ts.`ReqLevel` <= 5 AND ts.`SpellId` IN ({", ".join(map(str, moved))}); -- {cn}: {len(moved)} spells')
    w('')
    w('-- 6) Epic class mounts at 17 without Journeyman Riding: Charger (23214), Summon Charger (34767) and Dreadsteed (23161)')
    w('--    no longer need Journeyman Riding (33391) at the trainer (ReqAbility) or in spell_required. The core casts a known')
    w('--    mount without checking Riding, and the client does not check it either; the speed is the spell\'s own (100%).')
    w('--    Other mounts keep their requirements.')
    for k in (1, 2, 3):
        w(f'UPDATE `trainer_spell` SET `ReqAbility{k}` = 0 WHERE `SpellId` IN ({", ".join(map(str, EPIC_MOUNTS))}) AND `ReqAbility{k}` = 33391;')
    w(f'DELETE FROM `spell_required` WHERE `spell_id` IN ({", ".join(map(str, EPIC_MOUNTS))}) AND `req_spell` = 33391;')
    open(os.path.join(a.out, 'db-world', 'base', 'mod_temucraft_early_spells.sql'), 'w', encoding='utf-8', newline='\n').write('\n'.join(L) + '\n')

    R = []
    w = R.append
    w('-- mod-temucraft-classes: puts the early spells back to the stock levels (run it by hand). Built by tools/build_early_spells.py.')
    w('-- Only rows still at the early level change. mod_temucraft_early_spells.sql applies again whenever the server sees it')
    w('-- changed: to keep the stock levels, also remove that file (or the module) before the next start.')
    w('-- The trainer levels other module files set (Parachute, Totemic Recall, Heroic Leap, Redirect, Rune of Power, Call of')
    w('-- the Pack) go back to their earlier Temucraft levels at the end.')
    w('DROP TEMPORARY TABLE IF EXISTS `tmp_temucraft_early_spells`;')
    w('CREATE TEMPORARY TABLE `tmp_temucraft_early_spells` (`Class` tinyint unsigned NOT NULL, `SpellId` int unsigned NOT NULL,')
    w('  `StockLevel` tinyint unsigned NOT NULL, `NewLevel` tinyint unsigned NOT NULL, PRIMARY KEY (`Class`, `SpellId`));')
    w('INSERT INTO `tmp_temucraft_early_spells` (`Class`, `SpellId`, `StockLevel`, `NewLevel`) VALUES')
    for i, (c, s, o, n_, cm) in enumerate(vals):
        w(f'({c}, {s}, {o}, {n_}){"," if i < len(vals) - 1 else ";"} -- {cm}')
    w('UPDATE `trainer_spell` ts')
    w('JOIN `trainer` t ON t.`Id` = ts.`TrainerId` AND t.`Type` = 0')
    w('JOIN `tmp_temucraft_early_spells` e ON e.`Class` = t.`Requirement` AND e.`SpellId` = ts.`SpellId`')
    w('SET ts.`ReqLevel` = e.`StockLevel`')
    w('WHERE ts.`ReqLevel` = e.`NewLevel`;')
    w('DROP TEMPORARY TABLE `tmp_temucraft_early_spells`;')
    w('')
    w(f'DELETE FROM `trainer_spell` WHERE `VerifiedBuild` = {ADDED_BUILD};')
    w('')
    w('DROP TEMPORARY TABLE IF EXISTS `tmp_temucraft_early_quests`;')
    w('CREATE TEMPORARY TABLE `tmp_temucraft_early_quests` (`ID` int unsigned NOT NULL PRIMARY KEY, `StockMin` tinyint unsigned NOT NULL,')
    w('  `NewMin` tinyint unsigned NOT NULL, `StockLevel` smallint NOT NULL, `NewLevel` smallint NOT NULL);')
    w('INSERT INTO `tmp_temucraft_early_quests` (`ID`, `StockMin`, `NewMin`, `StockLevel`, `NewLevel`) VALUES')
    for i, (q, ml, P, ql, nql) in enumerate(qvals):
        w(f'({q}, {ml}, {P}, {ql}, {nql}){"," if i < len(qvals) - 1 else ";"}')
    w('UPDATE `quest_template` q JOIN `tmp_temucraft_early_quests` e ON e.`ID` = q.`ID` SET q.`MinLevel` = e.`StockMin` WHERE q.`MinLevel` = e.`NewMin`;')
    w('UPDATE `quest_template` q JOIN `tmp_temucraft_early_quests` e ON e.`ID` = q.`ID` SET q.`QuestLevel` = e.`StockLevel` WHERE q.`QuestLevel` = e.`NewLevel` AND e.`NewLevel` <> e.`StockLevel`;')
    w('DROP TEMPORARY TABLE `tmp_temucraft_early_quests`;')
    w('')
    w('DELETE FROM `mod_temucraft_early_spell_quest`;')
    w('')
    w('-- epic class mounts: Journeyman Riding needed again (the starting area rows went with VerifiedBuild above)')
    w('UPDATE `trainer_spell` SET `ReqAbility2` = 33391 WHERE `SpellId` IN (23214, 23161) AND `ReqAbility2` = 0;')
    w('UPDATE `trainer_spell` SET `ReqAbility1` = 33391 WHERE `SpellId` = 34767 AND `ReqAbility1` = 0;')
    w('INSERT IGNORE INTO `spell_required` (`spell_id`, `req_spell`) VALUES (23214, 33391), (34767, 33391), (23161, 33391);')
    w('')
    w('-- levels set by other mod-temucraft-classes files (their pre-early-spells values)')
    w('UPDATE `trainer_spell` SET `ReqLevel` = 10 WHERE `SpellId` = 55001 AND `VerifiedBuild` = -1811 AND `ReqLevel` = 5;   -- Parachute')
    w('UPDATE `trainer_spell` SET `ReqLevel` = 10 WHERE `SpellId` = 36936 AND `ReqLevel` = 5;   -- Totemic Recall')
    w('UPDATE `trainer_spell` SET `ReqLevel` = 40 WHERE `SpellId` = 6544 AND `VerifiedBuild` = -1811 AND `ReqLevel` = 17;   -- Heroic Leap')
    w('UPDATE `trainer_spell` SET `ReqLevel` = 42 WHERE `SpellId` = 73981 AND `VerifiedBuild` = -1811 AND `ReqLevel` = 18;   -- Redirect')
    w('UPDATE `trainer_spell` SET `ReqLevel` = 50 WHERE `SpellId` = 96073 AND `VerifiedBuild` = -1811 AND `ReqLevel` = 19;   -- Rune of Power')
    w('UPDATE `trainer_spell` SET `ReqLevel` = 40 WHERE `SpellId` = 96074 AND `VerifiedBuild` = -1811 AND `ReqLevel` = 17;   -- Call of the Pack')
    open(os.path.join(a.out, 'optional', 'mod_temucraft_early_spells_revert.sql'), 'w', encoding='utf-8', newline='\n').write('\n'.join(R) + '\n')

    # ---------- summary ----------
    print('trainer rows changed per class (first ranks / ranks):', counts, 'total', len(vals))
    print('dependency fixes:', [(cname[c], name[(c, s)], o, n_) for c, s, o, n_ in fixed])
    print('sold at the trainer:', [(cname[c], v[2], v[0], v[1]) for (c, s), v in sorted(sell.items())])
    print('quests moved:', len(quest_target), 'skip map:', {sname[s]: sorted(v) for s, v in skip_map.items()})
    print('starting area lists:', starter_rows)
    print('problems:', problems)


def learned_by(spell, ts, class_tr, c):
    """Trainer spells that teach this spell by a learn effect, for this class (from the proposal's Spell.dbc reader)."""
    return LEARNED.get(spell, set())


LEARNED = {5784: {1710}, 13819: {13820}, 34769: {34768}}   # class mount quests: the trainer's learn spell teaches them

if __name__ == '__main__':
    main()
