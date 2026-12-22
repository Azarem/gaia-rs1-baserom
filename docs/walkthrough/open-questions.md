# Open questions

## To check in Mesen2

| Id | Question | Cheap test |
| --- | --- | --- |
| Q1 | Is `$7E:1125` (`event_rank`) the guide's battle count? | Read it when each character's opening starts: expect Albert 0, Jamil 80, Gray 48, Hawk 32, Aisha, Claudia and Barbara 64, Sif 0. Then read it before and after one battle |
| Q2 | Where are the good and evil points? Lead: `$7E:10F8` | In O1, save before the Diana choice, take each option, compare `$7E:1000`-`$11FB` (charity +1 on option 2). Hawk's merchants do the same for evil |
| Q3 | Title, character select and name entry: answered (see [scripting.md](scripting.md), inputs). Still open: which button talks, parent menus | Play one conversation |
| Q4 | Is there a RAM flag for "text box open" or "waiting for a button"? | Snapshot work RAM with a text box open, waiting and closed, then compare |
| Q5 | Does the Underworld route need 9 or 10 evil points? [GF] says 10 in its rules and 9 in the scenario summary | Read the minstrel's script once Q2 is known |
| Q6 | Do the glitches happen on the unpatched Japanese ROM (Obsidian Sword Saruin, Falcon Slash cancel, missing Gold Dragon)? | [GF] played the English patch, which fixes some bugs |
| Q7 | Map words and coordinates for every checkpoint | Fill in as states are made |
| Q8 | Which town has the man for the Isle of Evil? | [GF] shows him only in a picture |

## Contradictions and gaps in the guide

| Id | Where | Problem |
| --- | --- | --- |
| Q9 | L1 | "Heading left leads to the next area, but heading left leads to two chests": one of the two must be another direction |
| Q10 | E3 | The chest list and the route disagree: the list has no 300g pair, Leather Hat, 1500g or Expensive Ring |
| Q11 | M5 | Both Blue Dragons are given 2750 HP, although the text calls the adult much tougher |
| Q12 | E5 | Returning the gold may give charity; the guide has only heard so |
| Q13 | E2 | No closing count, and no name match in the points list (it says settlers' village kidnapping) |
| Q14 | O6 | Unclear whether E5 and E6 are really required before the Jean rescue. E5 closes at 80 and E6 opens at 96, and Claudia starts at 64, so missing E5 is easy |
| Q15 | L5 | What opens the Frozen Castle: the count (880) or the Ruby. The table says the count |
| Q16 | Everywhere | "Ahmad" and "Ahmed", "Jean" and "Gian", "Gray" and "Grey" are the same people |
