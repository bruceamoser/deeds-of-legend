"""Run controlled encounter comparisons for four published example heroes."""
from dataclasses import dataclass, replace
from random import Random
from statistics import mean


@dataclass(frozen=True)
class Creature:
    hp: int
    dr: int
    evasion: int
    threat: int
    attack: tuple
    count: int
    targets: int = 1
    regeneration: int = 0
    fire_dr: int = 0
    physical: bool = True


def tier(rng, attribute, banes=0):
    dice = sorted(rng.randint(1, 6) for _ in range(3 + abs(banes)))
    kept = dice[:3] if banes >= 0 else dice[-3:]
    total = sum(kept) + attribute
    if kept == [1, 1, 1] or total <= 8:
        return 0
    if kept == [6, 6, 6] or total >= 15:
        return 2
    return 1


PROFILES = {
    "Scrappers": Creature(8, 0, 1, 0, (5, 3, 2), 5),
    "Shield soldiers": Creature(16, 2, 0, 0, (6, 4, 3), 3),
    "Shield soldiers, braced": Creature(16, 2, 2, 0, (6, 4, 3), 3),
    "Bridge troll": Creature(26, 1, 0, 1, (7, 5, 3), 1, regeneration=3),
    "Bridge troll, no fire": Creature(26, 1, 0, 1, (7, 5, 3), 1, regeneration=3),
    "Red dragon, sweep": Creature(56, 3, 0, 2, (10, 7, 5), 1, targets=2, fire_dr=3),
    "Red dragon, breath": Creature(56, 3, 0, 2, (10, 7, 5), 1, targets=2, fire_dr=3, physical=False),
}


PROFILES["Shield soldiers, 14 HP braced"] = replace(
    PROFILES["Shield soldiers, braced"], hp=14)
PROFILES["Red dragon, candidate"] = replace(
    PROFILES["Red dragon, breath"], attack=(14, 10, 6))
PROFILES["Red dragon, candidate worn party"] = PROFILES["Red dragon, candidate"]


def encounter(rng, level, name, foe):
    maximum = [20 + 6*(level-1), 15 + 4*(level-1),
               13 + 3*(level-1), 15 + 4*(level-1)]
    hp = maximum.copy()
    # Borin, Lira, Vaelis and Mara, in fixed player-first order.
    reserves = [13 + 2*(level-1), 7 + 2*(level-1)]
    if name.endswith("worn party"):
        reserves = [reserve // 2 for reserve in reserves]
    enemy = [foe.hp] * foe.count
    fallen = set()
    spent = 0
    for round_number in range(1, 21):
        burned = set()
        for hero, value in enumerate(hp):
            live = [i for i, remaining in enumerate(enemy) if remaining > 0]
            if not live:
                return round_number, True, bool(fallen), spent
            if value <= 0:
                continue
            if hero == 3 and reserves[1]:
                wounded = [i for i, current in enumerate(hp) if maximum[i]-current >= 6]
                if wounded:
                    target = min(wounded, key=lambda i: hp[i]/maximum[i])
                    hp[target] = min(maximum[target], hp[target] + (3, 6, 9)[tier(rng, 2)])
                    reserves[1] -= 1
                    spent += 1
                    continue
            targets = live[:1]
            attr = (1, 2, 2, 0)[hero]
            profile = (3, 4, 6) if hero < 2 else (2, 3, 5) if hero == 2 else (1, 1, 2)
            fire = hero == 2
            elemental = fire
            if hero < 2 and level >= 7:
                profile, targets = (3, 5, 8), live[:3]
            elif hero < 2 and level >= 3 and len(live) >= 2:
                profile, targets = (2, 3, 5), live[:3]
            elif hero == 2 and level >= 3 and reserves[0] >= 3:
                if name.endswith("no fire") or name.startswith("Red dragon"):
                    profile, fire = (3, 5, 7), False
                else:
                    profile, targets = (3, 5, 8), live[:3]
                reserves[0] -= 3
                spent += 3
            elif hero == 2 and (name.endswith("no fire") or name.startswith("Red dragon")):
                # Use the character's level-1 Ray of Frost for this comparison.
                fire = False
            margin = 0 if round_number == 1 and name.endswith("braced") else foe.evasion
            hit = profile[tier(rng, attr, margin)]
            dr = foe.fire_dr if fire else 0 if elemental else foe.dr
            for target in targets:
                enemy[target] -= max(1, hit-dr)
                if fire:
                    burned.add(target)
        if max(enemy) <= 0:
            return round_number, True, bool(fallen), spent
        for i, remaining in enumerate(enemy):
            if remaining <= 0:
                continue
            live_heroes = [j for j, current in enumerate(hp) if current > 0]
            for target in live_heroes[:foe.targets]:
                defense = tier(rng, (0, 2, 1, 0)[target], foe.threat)
                hp[target] = max(0, hp[target]-max(1, foe.attack[defense] - (target == 0 and foe.physical)))
                if hp[target] == 0:
                    fallen.add(target)
            if i not in burned:
                enemy[i] = min(foe.hp, remaining + foe.regeneration)
        if max(hp) == 0:
            return round_number, False, True, spent
    return 20, False, bool(fallen), spent


def main():
    print("level,matchup,rounds_on_win,win_pct,any_zero_hp_pct,party_spent_sp")
    for level in (1, 3, 7, 10):
        for name, creature in PROFILES.items():
            rng = Random(949)
            results = [encounter(rng, level, name, creature) for _ in range(2000)]
            wins = [rounds for rounds, win, _, _ in results if win]
            print(f'{level},{name},{mean(wins) if wins else 0:.2f},{len(wins)/20:.1f},'
                  f'{mean(fell for _, _, fell, _ in results)*100:.1f},'
                  f'{mean(sp for _, _, _, sp in results):.2f}')


if __name__ == "__main__":
    main()
