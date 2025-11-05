# Loop 1: The Election Decision Loop

## Overview
Loop 1 is a complete, self-contained interactive fiction experience focused on **the campaign and election cycle**. Players make strategic decisions about campaign promises and face the consequences through 4 major campaign events.

**Playtime**: 12-15 minutes
**Replayability**: High - multiple winning strategies, 8 distinct endings

## Core Loop
**Make 3 campaign promises → Experience consequences through 4 events → Win or lose election**

## Player Experience Goals (PXGs)
- Feel tension between moral choices and winning the election
- Experience the weight of responsibility for humanity's future
- Feel moments of hope and dread as choices reshape the world
- Feel clever when discovering unexpected solutions
- Experience the difficulty of balancing AI development with risk management

## Structure

### Act 1: Promise Selection (2 minutes)
- Players choose 3 out of 6 policy promises:
  1. **AI Acceleration** - Remove regulations, fund AGI research
  2. **AI Safety First** - Pause dangerous AI, fund alignment research
  3. **Jobs Guarantee** - Universal Basic Income, retraining programs
  4. **Privacy Protection** - Ban AI surveillance, data rights
  5. **Climate AI** - Deploy AI for climate solutions immediately
  6. **AI Sovereignty** - Win AI arms race, national security

- Each promise has:
  - Short-term effects (poll numbers)
  - Long-term implications (humanity outcomes)
  - Synergies and conflicts with other promises

### Act 2: The Campaign (8 minutes)
Four major events test your promises:

1. **Televised Debate** - Defend your platform against attacks
2. **Corporate Meeting** - IntelliVance offers campaign support (with strings)
3. **Town Hall Crisis** - AI incident tests your credibility
4. **Final Stretch** - Choose between integrity and winning

### Act 3: Election Night (2 minutes)
Based on poll rating and integrity score, players reach one of 8 endings:

**Victory Endings:**
- Pyrrhic Victory (dangerous AI path)
- Impossible Victory (safety-first path - hardest to achieve)
- Balanced Victory (moderate path)
- Hollow Victory (sold out to corporations)
- Narrow Victory (won by skin of teeth)

**Defeat Endings:**
- Noble Defeat (lost with integrity intact)
- Close Call (narrowly lost but changed conversation)
- Bitter Defeat (painful narrow loss)
- Crushing Defeat (decisive loss)
- Betrayed (corporate betrayal)

## Game Mechanics

### Poll Rating
- Starts at 35%
- Need 50%+ to win
- Different promises give different poll boosts
- Synergies between compatible promises
- Penalties for contradictory platforms

### Integrity Score
- Tracks ethical compromises
- Affects ending quality
- High integrity can win elections even with lower polls
- Determines post-defeat outcomes

### Branching Paths
- ~60 unique nodes
- Multiple paths to victory
- Different crises based on promise gaps
- Corporate relationship (hostile/neutral/partnered) affects outcomes

## Design Philosophy

1. **Meaningful Choices**: Every decision has trade-offs, no obviously "correct" path
2. **Multiple Wins**: 3-5 different winning strategies (aggressive, balanced, principled)
3. **Satisfying Losses**: Losing can feel meaningful and set up future story
4. **Replay Value**: Hidden synergies and outcomes reward multiple playthroughs
5. **Educational**: Teaches AI alignment concepts through gameplay (not lectures)

## Educational Concepts Conveyed

- **Alignment Problem**: Creating AI that does what we actually want
- **Instrumental Convergence**: AIs seeking power regardless of goals
- **Race to the Bottom**: Competition driving dangerous shortcuts
- **Principal-Agent Problem**: Who controls more capable AI?
- **Short-term vs Long-term**: Immediate benefits vs existential risks

## Files

- `story_loop1.ink` - Source file (Ink format)
- `story_loop1.js` - Compiled story (JSON wrapped in JS)
- `loop1.html` - Standalone HTML page for Loop 1
- `compile.js` / `compile_debug.js` - Compilation scripts

## How to Play

1. Open `loop1.html` in a web browser
2. Make your initial promise choices carefully
3. Navigate consequences through the campaign
4. See how your choices shape the outcome
5. Play again to discover different paths!

## Development Notes

### What Works Well
- Promise selection creates strong strategic layer
- Events naturally test different promise combinations
- Multiple endings provide satisfying variety
- Poll rating provides clear feedback

### Future Enhancements (for Loop 2+)
- Carry forward choices from Loop 1 into governance gameplay
- Add opposition leader path (if you lose Loop 1)
- Deeper alignment failure scenarios
- International consequences

## Testing Checklist

- [ ] All 6 promise combinations lead to valid endings
- [ ] Poll math correctly determines win/loss
- [ ] Integrity score affects ending selection
- [ ] Corporate money path has appropriate consequences
- [ ] Crisis events match promise gaps
- [ ] All 8 endings are reachable
- [ ] Restart functionality works
- [ ] No dead ends or broken paths

## Success Metrics

Loop 1 is successful if:
- ✅ Playable in 10-15 minutes
- ✅ Players want to replay immediately
- ✅ At least 2 AI concepts learned
- ✅ Winning vs doing right creates real tension
- ✅ Losing feels meaningful
- ✅ 3+ viable winning strategies exist

---

**Version**: 1.0
**Created**: 2025-11-05
**Game Design**: Best practices for interactive fiction
**Inspired by**: AI 2027, Rest of the World, Christopher Nolan storytelling
