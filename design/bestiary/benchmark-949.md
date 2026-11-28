# Four-creature balance comparison

Run `python3 design/bestiary/benchmark-949.py` for the full results. The
script runs 2,000 seeded trials per case. The results describe a controlled
combat model. Table play remains the test for the actual encounter targets.

## The party

The published level-1 builds are Borin Bridgekeeper, Lira Ashbow,
Vaelis Emberglass, and Mara Reedheart. Use the HP and SP on the individual
sheets. Lira's sheet gives 5 SP while the example index gives 3. Lira does
not spend SP in this model.

| Level | Borin HP | Lira HP | Vaelis HP / SP | Mara HP / SP |
|---|---:|---:|---:|---:|
| 1 | 20 | 15 | 13 / 13 | 15 / 7 |
| 3 | 32 | 23 | 19 / 17 | 23 / 11 |
| 7 | 56 | 39 | 31 / 25 | 39 / 19 |
| 10 | 74 | 51 | 40 / 31 | 51 / 25 |

At level 3 Borin advances Bladework through Sweeping Blade II (9 DP beyond
his starting purchases). Lira advances Precision through Split the Flight III
(13 DP). Vaelis learns Flame III–IV and Air II–III (9 DP), giving access to
Fireball and Lightning Bolt. Each can afford those choices with the 17 DP from
levels 2 and 3. At level 7 Borin buys Sweeping Blade III and Iron Tempest
(9 DP), and Lira buys Anatomist's Volley (5 DP). At level 10 the modeled
characters retain those attack options. Mara uses her starting Mend and Basic
Unarmed throughout, saving DP. Later class signatures are outside the action
model.

Heroes act first every round, concentrate attacks, and have their preferred
ranges. Multi-target attacks hit up to three available enemies with no ally
in the area. Lira uses the baseline Volley damage, without the study bonus.
Mara spends Mend when a hero is missing at least 6 HP and can heal a hero at
0. Opponents focus the front of the party and dragon attacks can reach two
heroes. Trials omit movement, condition riders, Grit, death rolls, and
reactions other than the braced shield case. Braced is an upper bound that
applies stacked Defend and Shield Hunker after the first round to all attacks.
Actual blockability and reaction timing will give different coverage. SP
reported is total party spending. The main cases start with full reserves.

## Current profiles

Winning rounds averaged over wins. The percentage is trials in which at
least one hero reached 0 HP, including losses. A dash indicates no wins.

| Encounter | Total CV | Level 1 rounds / 0 HP | Level 3 | Level 7 | Level 10 |
|---|---:|---:|---:|---:|---:|
| Five Goblin Scrappers | 40 | 4.79 / 0.4% | 2.00 / 0% | 1.86 / 0% | 1.86 / 0% |
| Three Shield Soldiers | 51 | 6.54 / 6.1% | 2.30 / 0% | 1.89 / 0% | 1.89 / 0% |
| Three Shield Soldiers, braced | 51 | 8.23 / 12.8% | 2.60 / 0% | 1.90 / 0% | 1.90 / 0% |
| Bridge Troll, fire available | 24 | 2.95 / 0% | 2.46 / 0% | 2.10 / 0% | 2.10 / 0% |
| Bridge Troll, no fire | 24 | 3.46 / 0% | 2.90 / 0% | 2.38 / 0% | 2.38 / 0% |
| Red Dragon, claw sweep | 104 | — / 100% | 8.56 / 98.7% | 5.78 / 0% | 5.78 / 0% |
| Red Dragon, furnace breath | 104 | 10.00 / 100% | 8.63 / 99.9% | 5.78 / 0% | 5.78 / 0% |

The level-1 dragon breath case yielded two wins out of 2,000. At level 3,
the group won 60.1% against sweep and 39.4% against breath. At levels 7 and
10, it won every current-profile dragon trial, spending an average 19.68 SP.

## Proposed changes for the next trial

- **Goblin Scrapper.** Keep HP 8, its movement abilities, and CV 8 for now.
  Five fit the level-1 duration benchmark. At level 3 or higher, spread them
  across separate approaches and test whether they remain useful as support.
  The model's clustered targets strongly favor the party's area attacks.
- **Shield Soldier.** Test 14 HP beside the current 16 HP, keeping its shield
  identity and damage. The 14 HP braced case cut the level-1 fight from 8.23
  to 7.19 rounds, and drops from 12.8% to 6.4%. Carry CV 17 into that trial:
  the tested endurance comes partly from shield coverage, which nominal HP
  and the seed calculation alone do not measure. Test how many attacks
  actually qualify before changing CV.
- **Bridge Troll.** Keep HP 26, Knit Flesh, and CV 24. Fire shortened the
  level-1 solo by about half a round, so the counter works. The solo is below
  the 40-CV standard seed. Test the printed 43-CV bridge encounter with the
  Road Bandit and Bandit Bow before making the troll tougher.
- **Red Dragon.** Keep HP 56 for the next trial. Test furnace breath at
  14/10/6 fire damage on Weak/Standard/Strong defense, alongside current
  10/7/5. The raised damage put at least one level-7 hero at 0 in 56.5%
  of full-reserve trials and 68.4% with half reserves. At level 10 the same
  figures were 1.8% and 3.7%. This makes the higher profile a candidate
  for a dangerous level-7 fight or a level-10 fight with additional pressure.
  Treat 132 as the seed CV if the stronger breath replaces sweep as the
  two-target reference action at the existing utility factor. First confirm
  breath frequency, actual targets and Burning together in play. Keep CV
  104 for the current published profile.

Compare these cases again with divided approaches, an encounter later in the
day, and a party without Mara. Those tests will show how much the current
numbers depend on clustering and healing before any published profile changes.


## Follow-up at half SP

Run `python3 design/bestiary/benchmark-949.py --follow-up`. Each comparison uses
half the modeled casters' maximum SP, rounded down. In the no-healing trial,
Mara remains the fourth hero and uses Basic Unarmed in place of Mend. This
isolates healing while keeping the same party size. Movement and condition
riders, including Burning, remain outside the model. Spread-out scrappers are
modeled as allowing one target per attack, with no extra time spent moving.
The bridge encounter uses the Bridge Troll, Road Bandit and Bandit Bow with
their printed damage profiles. The dragon uses breath every round and can
reach two targets. Braced shields still represent broad shield-block coverage.

Each cell gives **rounds on wins / win % / trials with a hero at 0 HP %**.
A dash indicates no wins. Each case has 2,000 trials.

| Encounter | Level | Mend available | No healing |
|---|---:|---:|---:|
| Scrappers spread out | 1 | 4.79 / 100.0% / 0.4% | 4.56 / 100.0% / 61.2% |
| Shield soldiers 14 HP unbraced | 1 | 5.69 / 100.0% / 4.5% | 5.98 / 99.5% / 98.2% |
| Shield soldiers 14 HP braced | 1 | 6.98 / 100.0% / 38.5% | 7.67 / 91.2% / 100.0% |
| Bridge troll with allies | 1 | 5.28 / 100.0% / 34.5% | 6.40 / 86.7% / 97.9% |
| Red dragon current breath | 1 | — / 0.0% / 100.0% | — / 0.0% / 100.0% |
| Red dragon stronger breath | 1 | — / 0.0% / 100.0% | — / 0.0% / 100.0% |
| Scrappers spread out | 3 | 4.77 / 100.0% / 0.0% | 4.27 / 100.0% / 0.4% |
| Shield soldiers 14 HP unbraced | 3 | 2.05 / 100.0% / 0.0% | 2.05 / 100.0% / 0.0% |
| Shield soldiers 14 HP braced | 3 | 2.21 / 100.0% / 0.0% | 2.22 / 100.0% / 0.0% |
| Bridge troll with allies | 3 | 2.75 / 100.0% / 0.0% | 2.70 / 100.0% / 0.0% |
| Red dragon current breath | 3 | 8.78 / 14.4% / 100.0% | 8.00 / 0.1% / 100.0% |
| Red dragon stronger breath | 3 | — / 0.0% / 100.0% | — / 0.0% / 100.0% |
| Scrappers spread out | 7 | 4.09 / 100.0% / 0.0% | 3.98 / 100.0% / 0.0% |
| Shield soldiers 14 HP unbraced | 7 | 1.60 / 100.0% / 0.0% | 1.60 / 100.0% / 0.0% |
| Shield soldiers 14 HP braced | 7 | 1.58 / 100.0% / 0.0% | 1.58 / 100.0% / 0.0% |
| Bridge troll with allies | 7 | 2.10 / 100.0% / 0.0% | 2.06 / 100.0% / 0.0% |
| Red dragon current breath | 7 | 6.09 / 100.0% / 0.2% | 5.67 / 100.0% / 37.5% |
| Red dragon stronger breath | 7 | 6.60 / 97.2% / 68.4% | 6.25 / 90.4% / 97.1% |
| Scrappers spread out | 10 | 4.09 / 100.0% / 0.0% | 3.98 / 100.0% / 0.0% |
| Shield soldiers 14 HP unbraced | 10 | 1.60 / 100.0% / 0.0% | 1.60 / 100.0% / 0.0% |
| Shield soldiers 14 HP braced | 10 | 1.58 / 100.0% / 0.0% | 1.58 / 100.0% / 0.0% |
| Bridge troll with allies | 10 | 2.10 / 100.0% / 0.0% | 2.06 / 100.0% / 0.0% |
| Red dragon current breath | 10 | 5.87 / 100.0% / 0.0% | 5.42 / 100.0% / 0.6% |
| Red dragon stronger breath | 10 | 5.89 / 100.0% / 3.7% | 5.50 / 100.0% / 43.3% |


The spread-out scrappers last longer at higher levels than the clustered
baseline. The 14 HP shield formation still varies widely with shield coverage.
At level 1, the bridge encounter with allies is a substantial step up from the
solo troll. At level 7 the current dragon breath already puts heroes at 0 in
more than a third of trials without healing. The stronger breath is a much
better fit for a level-10 danger test. Exact CV changes need trials with named
terrain, positioning, and action choices. Leave published HP and CV as printed.
