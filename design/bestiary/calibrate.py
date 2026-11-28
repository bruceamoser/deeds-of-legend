"""Compare encounter candidates at the table using explicit hero benchmarks."""
import argparse
import csv
from functools import lru_cache
from itertools import product
from pathlib import Path
import re
import sys


@lru_cache
def outcomes(attribute, banes):
    counts = [0, 0, 0]
    for dice in product(range(1, 7), repeat=3 + abs(banes)):
        ordered = sorted(dice)
        kept = ordered[-3:] if banes < 0 else ordered[:3]
        total = sum(kept) + attribute
        tier = 0 if kept == [1, 1, 1] else 2 if kept == [6, 6, 6] else 0 if total <= 8 else 1 if total <= 14 else 2
        counts[tier] += 1
    return [count / sum(counts) for count in counts]


def damage(probabilities, profile, resistance):
    return sum(chance * max(1, amount - resistance)
               for chance, amount in zip(probabilities, profile, strict=True))


def field(card, name):
    return re.search(rf'\*\*{name}:\*\* ([^·\n]+)', card)[1].strip()


def banes(card, name):
    value = field(card, name)
    if value == 'None':
        return 0
    count, kind = value.split()[:2]
    return int(count) if kind.startswith('Bane') else -int(count)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--hero-attack', required=True, nargs=3, type=int,
                        metavar=('WEAK', 'STANDARD', 'STRONG'))
    parser.add_argument('--attack-attribute', required=True, type=int)
    parser.add_argument('--defense-attribute', required=True, type=int)
    parser.add_argument('--hero-physical-dr', required=True, type=int)
    parser.add_argument('--hero-hp-growth', required=True, type=int)
    parser.add_argument('--hero-fortitude', required=True, type=int)
    parser.add_argument('--level-one-sp', type=int, required=True,
                        help='Level 1 maximum SP, including known bonuses.')
    parser.add_argument('--level', required=True, type=int, choices=range(1, 11),
                        metavar='1–10')
    args = parser.parse_args()
    if min(args.hero_attack) < 1 or args.hero_hp_growth < 1:
        parser.error('Attack damage and HP growth must be positive.')
    hero_hp = 10 + args.level * args.hero_hp_growth + args.hero_fortitude
    hero_sp = args.level_one_sp + 2 * (args.level - 1)
    writer = csv.writer(sys.stdout)
    writer.writerow(['creature', 'level', 'hero_hp', 'hero_max_sp', 'creature_hp', 'cv',
                     'physical_attacks_equivalent', 'primary_damage_per_target',
                     'hero_hp_percent_per_primary_hit'])
    for file in sorted(Path(__file__).with_name('creatures').glob('*.md')):
        card = file.read_text()
        hp = int(field(card, 'HP'))
        dr = int(re.match(r'\d+', field(card, 'Armor DR'))[0])
        incoming = damage(outcomes(args.attack_attribute, banes(card, 'Evasion')),
                          args.hero_attack, dr)
        primary = list(map(int, field(card, 'Reference damage').split('/')))
        physical = field(card, 'Reference type') == 'physical'
        outgoing = damage(outcomes(args.defense_attribute, banes(card, 'Threat')),
                          primary[::-1], args.hero_physical_dr if physical else 0)
        writer.writerow([file.stem, args.level, hero_hp, hero_sp, hp, field(card, 'CV'),
                         f'{hp / incoming:.2f}', f'{outgoing:.2f}',
                         f'{100 * outgoing / hero_hp:.2f}'])


if __name__ == '__main__':
    main()
