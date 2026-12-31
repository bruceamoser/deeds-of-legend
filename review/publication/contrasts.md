# When a clue reads like an argument

[Issue 1410](https://github.com/bruceamoser/deeds-of-legend/issues/1410) covers the five adventure pages. [Foundry 406](https://github.com/bruceamoser/deeds-of-legend-foundry/issues/406) tracks the scene text. The other chapters below illustrate the review method.

## Read both halves

“The bell is a rescue request, not proof of plague” uses a linking verb and two noun phrases. In the second half the reader supplies “the bell is” again. The grammar makes the two phrases sound like competing answers to one question. They answer different questions. Why is Nera ringing? Why do travelers think there’s a plague? Brin started that story to collect a toll.

Try reading just the first half aloud. “The bell is a rescue request” still sounds odd. The noun “request” hides the person asking for help. In the DA’s clue table, “Nera is ringing the bell for help” gives her the action. At the shelter, the heroes hear two strokes, a long pause and another pair. They can check the chart or ask Oren. He recognizes the pattern but fears an ambush.

Read the preceding sentence as well. “The quiet bell then means the signal stopped, not automatic proof that she died” adds nothing after Nera stops ringing. What the DA needs to know is whether she can answer a call from below.

## What to look for

1. Read across line breaks, including short fragments and the two sides of a table. Look for “X is Y, not Z,” its reverse, or a denial followed by a correction in the next sentence.
2. Underline the subject and verb. If an object “is,” “means” or “represents” an abstract noun, put the person back into the sentence. Some definitions need that form. Check whether the reader learns how something works.
3. Ask who actually made the disputed claim. If someone lied, name the speaker in the DA’s notes. Keep the lie out of the narrator’s account of the facts. Give the players the evidence they can discover.
4. Cover the correction with a finger. If a player could now roll the wrong dice, spend the wrong resource or miss an exception, keep the distinction. If the preceding line already shows what happened, cut the explanation.
5. Read the result aloud in its intended voice. A clue the DA reads privately can name Nera. A description for the players at the ferry must let them discover who’s in the loft.

## Examples from the second review

| Passage | Finding | Editorial decision |
|---|---|---|
| Player, Beyond the Battlefield. “It is not a universal permission to identify every edible mushroom.” | An abstract noun hides what the forager knows. | “Even an experienced forager might have to leave an unfamiliar mushroom alone.” The card lists the limits. |
| Player, Equipment. “It is not a promise of four doses.” | An unnecessary metaphor after the d4 rule. | The d4 bottle can run dry after the first use. |
| Guide, Places and People. “Accepts a useful introduction or an agreed trade, not imaginary coin value.” | An invented objection in a table cell. | End after “trade.” |
| Guide, Hazards and Environment. “not as a toll on every useful observation.” | A metaphor repeats the instruction to show what the heroes uncovered. | Ask for Reason when the search is uncertain and something is at stake. |
| Player, Summons. “Roll the creature’s attack attribute, not your own” | A real choice between two available numbers. | Keep the correction. |

## Repeat the search

Run `python3 scripts/review_contrasts.py` from the repository root. The script prints the file, starting line, table column where relevant, reason to look and surrounding paragraph or cell. It groups matches within one passage. Run it on a chapter or a directory by passing its path. Check generated headings and rendered pages separately. No search can decide whether a correction earns its place.

The original adventure produced 13 passages to inspect, including the first clue cell and the paragraph about Nera resting. All five pages received a contextual edit. The [second review](readback.md) records the decisions for the next 59 passages and the section review of both readers. The eight remaining matches guard against specific mistakes in play.
