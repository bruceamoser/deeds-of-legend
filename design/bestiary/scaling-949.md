# Bestiary calibration for levels 1–100

## Advancement milestones

Advanced discipline entries, advanced spellbook sections, and the second class
signature open at level 25. Masteries, final spellbook sections, and the third
class signature open at level 65. Entry order and costs still apply. Grit awards
are a separate recovery decision.

Benchmark parties at levels 1, 10, 24, 25, 50, 64, 65, 80, and 100.
Use the adjacent levels to isolate what the new abilities change. Assign each
creature an intended range and encounter role. A creature's range helps the DA
choose an encounter and puts no restriction on when it can appear.

## Creature HP, actions, and CV

- Measure how many attack actions a weapon-heavy and a mixed party spend to
  defeat the creature after resistance. Include encounters where heroes spend
  actions reaching enemies or attending to an objective.
- Size opposing damage against actual hero HP at the intended levels. Record
  damage into the most exposed hero, falls to 0 HP, actions denied, and healing
  spent. Compare cumulative pressure over the encounter with the damage from a
  single landed attack. High-level damage should leave time to react.
- Adjust creature HP to buy the turns its behavior needs. For a pack, measure
  pressure after the first creature falls. For a solo, measure how much pressure
  is lost when control takes away its only Main Action.
- Record expected targets, usable actions, resistance, regeneration, and
  control or mobility that changes how many actions each side can take.
  Compare equal-CV encounters with different numbers of enemies.
- Recompute CV after tuning the profile. Compare the existing worksheet's
  estimate with the observed encounter totals. Fit the four-hero budget across
  the new level range alongside that comparison. Hold Evasion and Threat to
  their current dice rules. Use thresholds and resistances selectively.
- Keep the existing encounter targets as benchmarks (about four rounds for
  typical, six for hard, ten for extreme). Treat the 0 HP incidence targets as
  rates across encounters. Track results with and without a healer.

A hero with 4 combined ancestry and class HP and Fortitude +1 has 15 HP at
level 1, 111 at level 25, 271 at level 65, and 411 at level 100, before explicit
benefits. An enemy dealing 5 HP per turn threatens one third of that hero's
starting HP in one turn. At level 100, the same attack takes about 1% of maximum HP.
Increasing enemy HP can preserve its time on the field as party damage rises.
Look at damage, usable actions, and target access to establish pressure.

## Descriptors and creature families

The [Angband creature data](https://github.com/angband/angband/blob/master/lib/gamedata/monster.txt)
and [base templates](https://github.com/angband/angband/blob/master/lib/gamedata/monster_base.txt)
show the approach in the Moria lineage. Hounds reuse a recognizable creature
type, while their individual entries define their behaviors. Cold hounds and
blink dogs show two different directions a canine encounter can take.

For Deeds of Legend, give each variant a complete card with its own ID,
intended range, HP, actions and CV. Use family traits to write the card.
The DA uses the resulting profile directly. A descriptor should tell the DA
what the players can observe, what the creature does, and which response works.

| Family | Baseline | Variant | What changes in play |
|---|---|---|---|
| Hound | Trail Hound | Frost Hound | Holds ground and makes routes across a narrow front harder to use. |
| Hound | Trail Hound | Blink Hound | Breaks engagement and reappears on the other side of an exposed position. |
| Troll | Bridge Troll | Cinder Troll | Fire-fed recovery signals a different counter from the bridge troll. |
| Skeleton | Skeleton Sentry | Chainbound Sentry | Holds a chokepoint by pulling someone out of formation. |
| Goblin | Goblin Scrapper | Lantern Thief | Harasses the bearer and exploits areas the party leaves unlit. |

### Hound first pass

Retain scent tracking, fast movement, the basic bite, and pack tactics from
the Trail Hound. Use these ability drafts to test the variants beside it.

**Frost Hound.** Frost Bite, Main Action, one adjacent creature, Agility defense.
On Weak deal 7 cold damage and apply Slowed 2. On Standard deal 5 cold damage
and apply Slowed 1. On Strong deal 3 cold damage. Test Cold resistance 2 and Fire
weakness 1. Frost on the floor around its paws lets the party spot the threat
before closing. Track how many turns Slowed changes an actual movement decision.

**Blink Hound.** Slip the Leash, Reaction, after an adjacent attack resolves
against the hound while it can still act. Teleport to a visible unoccupied
square within 3 squares. This spends its Reaction. Test sight-blocking terrain
and engagements with two attackers. Track how often the blink costs the party
movement or a usable Main Action, and whether choosing where to stand can
take away the hound's preferred landing squares.

Review the Winter Wolf and Hell Hound alongside these drafts so the frost hound
has its own role and its cold attack adds a distinct choice to the family.
Set HP and CV from the party comparisons before promoting either draft into
the published roster.

## Whole-catalog pass

1. Group the roster by family, starting with existing sheets and preserving IDs.
2. Assign roles and intended level ranges across the roster. Find underserved
   ranges and roles before adding variants.
3. Benchmark hounds, goblin packs, shield formations, trolls, and dragons.
   Use the results to establish HP and attack ranges within each role.
4. Review each family for duplicate abilities and opportunities for counterplay.
   Re-run the benchmark when a variant adds denial, regeneration, attacks on
   multiple targets, or unusual access to a target.
5. Recompute each profile's CV, retest mixed encounters and party sizes, and
   update the worksheet, DA guide, and generated Foundry catalog from the
   reviewed creature sources.
