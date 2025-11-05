// LOOP 1: ELECTION DECISION LOOP
// Player Experience: Make 3 campaign promises → Experience consequences → Win/lose election

VAR poll_rating = 35
VAR promise_slot_1 = ""
VAR promise_slot_2 = ""
VAR promise_slot_3 = ""
VAR integrity_score = 10
VAR intellivance_relationship = "neutral"
VAR took_corporate_money = false
VAR debate_performance = "neutral"
VAR crisis_handled_well = false
VAR final_compromise = "none"

=== start ===
#CLEAR
#BACKGROUND: ./media/intro.webp

You stand in your campaign headquarters, six months before the most consequential election in human history.

Outside the window, the world races forward. Autonomous vehicles flow like rivers of steel. Holographic billboards shift and morph, each one powered by algorithms that know exactly what you want to see. In the distance, a delivery drone swarm moves in perfect synchronization—no human pilot, just pure artificial intelligence.

Your campaign manager, Maya Rodriguez, enters with a tablet glowing in her hands. Her expression is serious.

"The latest polls are in. You're trailing the incumbent by 15 points," she says, setting the tablet on the table. The incumbent's face stares back at you from the screen—confident, backed by IntelliVance, the world's most powerful AI company.

Maya continues: "The world is approaching AGI—artificial general intelligence. Maybe within five years, experts say. Some say two. The question isn't whether we'll create machines smarter than us. It's whether we'll survive what comes after."

She pulls up another screen showing six policy positions. "You need to define your platform NOW. Pick three areas to focus your campaign on. These promises will define who you are—and what future you're fighting for."

The weight of responsibility settles on your shoulders. Every choice matters.

* [Choose your platform] -> promise_selection

=== promise_selection ===
#CLEAR

CHOOSE YOUR THREE CAMPAIGN PROMISES

Select carefully. Each promise attracts different voters, creates different opportunities, and shapes humanity's future in different ways.

Current poll rating: {poll_rating}%

+ [1. AI ACCELERATION] -> select_acceleration
+ [2. AI SAFETY FIRST] -> select_safety
+ [3. JOBS GUARANTEE] -> select_jobs
+ [4. PRIVACY PROTECTION] -> select_privacy
+ [5. CLIMATE AI] -> select_climate
+ [6. AI SOVEREIGNTY] -> select_sovereignty

=== select_acceleration ===
~ promise_slot_1 = "acceleration"
~ poll_rating = poll_rating + 8

**AI ACCELERATION SELECTED**

"Remove regulations, unleash innovation, fund AGI research."

✓ Corporate support, economic growth messaging, tech optimist voters
✗ Safety risks, expert warnings, may accelerate race to the bottom

PROMISE 1 LOCKED. Poll rating: {poll_rating}%

Choose your second promise:

+ [2. AI SAFETY FIRST] -> select_safety_second
+ [3. JOBS GUARANTEE] -> select_jobs_second
+ [4. PRIVACY PROTECTION] -> select_privacy_second
+ [5. CLIMATE AI] -> select_climate_second
+ [6. AI SOVEREIGNTY] -> select_sovereignty_second

=== select_safety ===
~ promise_slot_1 = "safety"
~ poll_rating = poll_rating - 3

**AI SAFETY FIRST SELECTED**

"Pause dangerous AI development, fund alignment research, ensure human control."

✓ Expert support, long-term safety, academic backing, international cooperation
✗ Seen as anti-progress, corporate opposition, "letting China win"

PROMISE 1 LOCKED. Poll rating: {poll_rating}%

Choose your second promise:

+ [1. AI ACCELERATION] -> select_acceleration_second
+ [3. JOBS GUARANTEE] -> select_jobs_second
+ [4. PRIVACY PROTECTION] -> select_privacy_second
+ [5. CLIMATE AI] -> select_climate_second
+ [6. AI SOVEREIGNTY] -> select_sovereignty_second

=== select_jobs ===
~ promise_slot_1 = "jobs"
~ poll_rating = poll_rating + 5

**JOBS GUARANTEE SELECTED**

"Universal Basic Income, massive retraining programs, protect workers from automation."

✓ Worker support, union backing, addresses automation anxiety
✗ Expensive, "socialist" attacks, deficit concerns

PROMISE 1 LOCKED. Poll rating: {poll_rating}%

Choose your second promise:

+ [1. AI ACCELERATION] -> select_acceleration_second
+ [2. AI SAFETY FIRST] -> select_safety_second
+ [4. PRIVACY PROTECTION] -> select_privacy_second
+ [5. CLIMATE AI] -> select_climate_second
+ [6. AI SOVEREIGNTY] -> select_sovereignty_second

=== select_privacy ===
~ promise_slot_1 = "privacy"
~ poll_rating = poll_rating + 3

**PRIVACY PROTECTION SELECTED**

"Ban AI surveillance, establish data rights, end corporate data harvesting."

✓ Civil liberties voters, younger demographics, privacy advocates
✗ "Soft on crime" attacks, corporate opposition, law enforcement pushback

PROMISE 1 LOCKED. Poll rating: {poll_rating}%

Choose your second promise:

+ [1. AI ACCELERATION] -> select_acceleration_second
+ [2. AI SAFETY FIRST] -> select_safety_second
+ [3. JOBS GUARANTEE] -> select_jobs_second
+ [5. CLIMATE AI] -> select_climate_second
+ [6. AI SOVEREIGNTY] -> select_sovereignty_second

=== select_climate ===
~ promise_slot_1 = "climate"
~ poll_rating = poll_rating + 6

**CLIMATE AI SELECTED**

"Deploy AI immediately to solve climate crisis, carbon capture, renewable optimization."

✓ Environmental voters, urgency messaging, youth turnout
✗ Unproven technology, safety concerns, potential unintended consequences

PROMISE 1 LOCKED. Poll rating: {poll_rating}%

Choose your second promise:

+ [1. AI ACCELERATION] -> select_acceleration_second
+ [2. AI SAFETY FIRST] -> select_safety_second
+ [3. JOBS GUARANTEE] -> select_jobs_second
+ [4. PRIVACY PROTECTION] -> select_privacy_second
+ [6. AI SOVEREIGNTY] -> select_sovereignty_second

=== select_sovereignty ===
~ promise_slot_1 = "sovereignty"
~ poll_rating = poll_rating + 7

**AI SOVEREIGNTY SELECTED**

"Win the AI arms race, national security priority, American AI leadership."

✓ Patriotic voters, defense industry support, bipartisan appeal
✗ Accelerates international race-to-the-bottom, Cold War 2.0

PROMISE 1 LOCKED. Poll rating: {poll_rating}%

Choose your second promise:

+ [1. AI ACCELERATION] -> select_acceleration_second
+ [2. AI SAFETY FIRST] -> select_safety_second
+ [3. JOBS GUARANTEE] -> select_jobs_second
+ [4. PRIVACY PROTECTION] -> select_privacy_second
+ [5. CLIMATE AI] -> select_climate_second

// SECOND PROMISE SELECTIONS
=== select_acceleration_second ===
~ promise_slot_2 = "acceleration"
~ poll_rating = poll_rating + 7
{promise_slot_1 == "safety":
    ~ poll_rating = poll_rating - 5
    [CONTRADICTORY PROMISES!] Voters confused by mixed message. Poll penalty.
}
PROMISE 2 LOCKED. Poll rating: {poll_rating}%
-> select_third_prompt

=== select_safety_second ===
~ promise_slot_2 = "safety"
~ poll_rating = poll_rating - 3
{promise_slot_1 == "acceleration":
    ~ poll_rating = poll_rating - 5
    [CONTRADICTORY PROMISES!] Voters confused by mixed message. Poll penalty.
}
PROMISE 2 LOCKED. Poll rating: {poll_rating}%
-> select_third_prompt

=== select_jobs_second ===
~ promise_slot_2 = "jobs"
~ poll_rating = poll_rating + 5
{promise_slot_1 == "acceleration":
    ~ poll_rating = poll_rating + 3
    [SYNERGY BONUS!] "AI jobs" message resonates strongly.
}
PROMISE 2 LOCKED. Poll rating: {poll_rating}%
-> select_third_prompt

=== select_privacy_second ===
~ promise_slot_2 = "privacy"
~ poll_rating = poll_rating + 3
{promise_slot_1 == "safety":
    ~ poll_rating = poll_rating + 3
    [SYNERGY BONUS!] Coherent "responsible AI" platform.
}
PROMISE 2 LOCKED. Poll rating: {poll_rating}%
-> select_third_prompt

=== select_climate_second ===
~ promise_slot_2 = "climate"
~ poll_rating = poll_rating + 6
{promise_slot_1 == "acceleration":
    ~ poll_rating = poll_rating + 2
    [SYNERGY BONUS!] "AI solves everything" narrative.
}
PROMISE 2 LOCKED. Poll rating: {poll_rating}%
-> select_third_prompt

=== select_sovereignty_second ===
~ promise_slot_2 = "sovereignty"
~ poll_rating = poll_rating + 6
{promise_slot_1 == "acceleration":
    ~ poll_rating = poll_rating + 2
    [SYNERGY BONUS!] "America wins AI race" narrative.
}
{promise_slot_1 == "safety":
    ~ poll_rating = poll_rating - 4
    [CONTRADICTORY PROMISES!] Safety vs race dynamics clash.
}
PROMISE 2 LOCKED. Poll rating: {poll_rating}%
-> select_third_prompt

=== select_third_prompt ===

Choose your third and final promise:

+ {promise_slot_1 != "acceleration" && promise_slot_2 != "acceleration"} [1. AI ACCELERATION] -> select_acceleration_third
+ {promise_slot_1 != "safety" && promise_slot_2 != "safety"} [2. AI SAFETY FIRST] -> select_safety_third
+ {promise_slot_1 != "jobs" && promise_slot_2 != "jobs"} [3. JOBS GUARANTEE] -> select_jobs_third
+ {promise_slot_1 != "privacy" && promise_slot_2 != "privacy"} [4. PRIVACY PROTECTION] -> select_privacy_third
+ {promise_slot_1 != "climate" && promise_slot_2 != "climate"} [5. CLIMATE AI] -> select_climate_third
+ {promise_slot_1 != "sovereignty" && promise_slot_2 != "sovereignty"} [6. AI SOVEREIGNTY] -> select_sovereignty_third

// THIRD PROMISE SELECTIONS
=== select_acceleration_third ===
~ promise_slot_3 = "acceleration"
~ poll_rating = poll_rating + 6
{promise_slot_1 == "safety" || promise_slot_2 == "safety":
    ~ poll_rating = poll_rating - 5
    [CONTRADICTORY PROMISES!] Platform incoherent.
}
-> platform_locked

=== select_safety_third ===
~ promise_slot_3 = "safety"
~ poll_rating = poll_rating - 2
{promise_slot_1 == "acceleration" || promise_slot_2 == "acceleration":
    ~ poll_rating = poll_rating - 5
    [CONTRADICTORY PROMISES!] Platform incoherent.
}
{promise_slot_1 == "privacy" || promise_slot_2 == "privacy":
    ~ poll_rating = poll_rating + 2
    [SYNERGY BONUS!] Strong "responsible AI" coalition.
}
-> platform_locked

=== select_jobs_third ===
~ promise_slot_3 = "jobs"
~ poll_rating = poll_rating + 4
-> platform_locked

=== select_privacy_third ===
~ promise_slot_3 = "privacy"
~ poll_rating = poll_rating + 3
-> platform_locked

=== select_climate_third ===
~ promise_slot_3 = "climate"
~ poll_rating = poll_rating + 5
-> platform_locked

=== select_sovereignty_third ===
~ promise_slot_3 = "sovereignty"
~ poll_rating = poll_rating + 5
-> platform_locked

=== platform_locked ===
#CLEAR

**YOUR PLATFORM IS SET**

Promise 1: {promise_slot_1}
Promise 2: {promise_slot_2}
Promise 3: {promise_slot_3}

Current poll rating: {poll_rating}%
(You need 50% to win)

Maya looks at your final platform and nods slowly. "This is who you are now. Every decision from here on out will test these promises. Are you ready?"

The campaign trail awaits.

* [Begin the campaign] -> act_2_intro

// ============================================
// ACT 2: THE CAMPAIGN
// ============================================

=== act_2_intro ===
#CLEAR
#CLASS: chapter_title

**CHAPTER 1: THE CAMPAIGN**

Four months until election day.

Your platform is set. Now comes the hard part—defending it, living it, and hoping it's enough to win.

Over the next four months, you'll face moments that test your convictions. Each decision will either strengthen your message or undermine it.

Maya reminds you: "Politics is about principles meeting reality. Sometimes they align. Sometimes they collide."

* [Continue] -> event_debate

// ============================================
// EVENT 1: THE DEBATE
// ============================================

=== event_debate ===
#CLEAR
#AUDIO: ./media/audience-clapping.mp3

**TELEVISED DEBATE - 3 MONTHS TO ELECTION**

The stage lights are blinding. Ten million viewers watching. Your opponent stands at the podium across from you, confident and polished.

The incumbent has the advantage of IntelliVance's backing—the most powerful AI company on Earth. Their AI systems analyze every word, every gesture, optimizing their candidate's message in real-time.

The moderator asks the first question: "The nation faces an AI crossroads. What's your vision?"

You begin with your platform. The words feel right, principled.

Then your opponent strikes.

{promise_slot_1 == "safety" || promise_slot_2 == "safety" || promise_slot_3 == "safety": -> debate_safety_attack}
{promise_slot_1 == "acceleration" || promise_slot_2 == "acceleration" || promise_slot_3 == "acceleration": -> debate_acceleration_attack}
{promise_slot_1 == "jobs" || promise_slot_2 == "jobs" || promise_slot_3 == "jobs": -> debate_jobs_attack}
-> debate_generic_attack

=== debate_safety_attack ===
"My opponent wants to surrender America's AI leadership to China!" your opponent declares. "While we pause and study and debate, Beijing is building superintelligence. My opponent's 'caution' is really cowardice. It's a path to obsolescence."

The audience murmurs. Maya's voice crackles in your earpiece: "Strong attack. Hit back hard or you'll look weak."

How do you respond?

+ [Double down on safety] -> debate_safety_double
+ [Pivot to competitiveness] -> debate_safety_pivot
+ [Attack their record] -> debate_safety_attack_back

=== debate_safety_double ===
~ integrity_score = integrity_score + 2
~ poll_rating = poll_rating - 2
~ debate_performance = "principled"

"AI alignment isn't cowardice—it's wisdom," you say firmly. "A superintelligent AI aligned with Chinese values would be catastrophic. But so would an American AI that's unaligned with ANY human values. We're talking about creating something potentially more powerful than nuclear weapons. We need to get this right, not get it first."

The expert section of the audience applauds. But you can feel moderate voters shifting uncomfortably.

Maya's voice: "Principled, but we may have lost the middle."

* [Continue] -> debate_conclusion

=== debate_safety_pivot ===
~ integrity_score = integrity_score - 1
~ poll_rating = poll_rating + 3
~ debate_performance = "political"

"I'm not proposing we surrender leadership—I'm proposing we lead responsibly," you say, softening your stance. "We can move fast AND safe. American innovation with American values."

It's vague, but it works. The audience seems satisfied. Even your opponent looks slightly off-balance.

Maya's voice: "Smart play. Gained ground."

But you feel a small twinge. That wasn't quite what you believed.

* [Continue] -> debate_conclusion

=== debate_safety_attack_back ===
~ poll_rating = poll_rating + 2
~ debate_performance = "aggressive"

"You talk about leadership, but your AI policies have already cost 100,000 jobs with zero accountability," you fire back. "IntelliVance writes your speeches and funds your campaign. Who's really leading here—you or their algorithms?"

The audience gasps. Direct hit. Your opponent stammers a response.

Maya's voice: "Effective, but you sounded angry. Might turn off some voters."

* [Continue] -> debate_conclusion

=== debate_acceleration_attack ===
"My opponent wants to unleash AI without any guardrails," your opponent says. "They're proposing we build superintelligence and hope for the best. That's not leadership—it's gambling with humanity's future."

It's a good line. You can feel the audience's concern.

How do you respond?

+ [Emphasize prosperity] -> debate_accel_prosperity
+ [Promise oversight] -> debate_accel_oversight
+ [Lean into risk] -> debate_accel_risk

=== debate_accel_prosperity ===
~ poll_rating = poll_rating + 4
~ debate_performance = "optimistic"

"Fear won't solve our problems—innovation will," you say confidently. "AI will cure diseases, solve climate change, create abundance. Yes, we need to be smart about it. But we need to be bold. The future belongs to those who build it."

The audience responds enthusiastically. Your opponent looks rattled.

Maya's voice: "That landed well. Strong momentum."

* [Continue] -> debate_conclusion

=== debate_accel_oversight ===
~ integrity_score = integrity_score - 1
~ poll_rating = poll_rating + 1
~ debate_performance = "cautious"

"I'm not proposing zero guardrails," you clarify, hedging slightly. "We'll have oversight. But we won't let excessive regulation kill innovation."

It's a safe answer. Too safe. The audience seems unmoved.

Maya's voice: "Defensive. Neither inspiring nor reassuring."

* [Continue] -> debate_conclusion

=== debate_accel_risk ===
~ integrity_score = integrity_score + 2
~ poll_rating = poll_rating - 1
~ debate_performance = "honest"

"Every great achievement involves risk," you say. "The moon landing. The internet. AI is our generation's test. Yes, there are dangers. But there are greater dangers in falling behind—in letting less careful nations lead the way."

It's honest but sobering. The audience is quiet, thinking.

Maya's voice: "Honest answer. Hard to tell if it helped or hurt."

* [Continue] -> debate_conclusion

=== debate_jobs_attack ===
"My opponent's jobs guarantee is economic fantasy," your opponent says. "Universal Basic Income? Where's the money coming from? Taxpayers will foot the bill while my opponent plays Santa Claus."

The fiscal responsibility attack. Classic and effective.

How do you respond?

+ [Defend UBI economics] -> debate_jobs_defend
+ [Pivot to AI profits] -> debate_jobs_pivot
+ [Emotional appeal] -> debate_jobs_emotional

=== debate_jobs_defend ===
~ poll_rating = poll_rating + 2
~ debate_performance = "detailed"

"We've done the math," you say. "A 2% tax on AI company profits and high-frequency trading. The companies benefiting from automation will invest in the workers they're displacing. It's not charity—it's stability."

Some audience members nod. Others look skeptical. Numbers don't inspire.

Maya's voice: "Solid defense, but wonky. Didn't set hearts on fire."

* [Continue] -> debate_conclusion

=== debate_jobs_pivot ===
~ poll_rating = poll_rating + 4
~ debate_performance = "populist"

"You want to know where the money comes from?" you shoot back. "IntelliVance made $500 billion last year while automating 2 million jobs. They can afford to invest in the workers who built this country. This isn't fantasy—it's fairness."

The audience erupts in applause. Your opponent looks defensive.

Maya's voice: "Home run. That's going viral tonight."

* [Continue] -> debate_conclusion

=== debate_jobs_emotional ===
~ poll_rating = poll_rating + 3
~ integrity_score = integrity_score + 1
~ debate_performance = "empathetic"

"I've met workers who did everything right," you say quietly. "Worked hard, followed the rules, and now they're watching AI take their jobs. We owe them more than 'adapt or die.' We owe them dignity."

The audience is silent, moved. Even your opponent doesn't have a comeback.

Maya's voice: "Beautiful moment. That's going to resonate."

* [Continue] -> debate_conclusion

=== debate_generic_attack ===
Your opponent attacks your platform as unrealistic or contradictory. You defend competently. The exchange is professional but forgettable.

Maya's voice: "Solid, but not memorable. We need a moment."

~ poll_rating = poll_rating + 1

* [Continue] -> debate_conclusion

=== debate_conclusion ===
#CLEAR

The debate ends. Pundits analyze every word. Social media explodes with reactions.

{debate_performance == "principled": You held your ground, even when it cost you politically. Respect from experts, skepticism from moderates.}
{debate_performance == "political": You threaded the needle, saying what needed to be said. Effective, but slightly hollow.}
{debate_performance == "aggressive": You landed punches, but some viewers thought you went too far.}
{debate_performance == "optimistic": Your vision inspired people. They want to believe in that future.}
{debate_performance == "cautious": You played it safe. Safe doesn't win elections.}
{debate_performance == "honest": Your honesty was refreshing, even if the message was complex.}
{debate_performance == "detailed": Your policy knowledge showed, but didn't inspire.}
{debate_performance == "populist": You channeled voter anger brilliantly. The momentum is yours.}
{debate_performance == "empathetic": You connected emotionally. People saw your humanity.}

**Current poll rating: {poll_rating}%**

Maya approaches as you leave the stage. "Good work. But the campaign isn't over. Next up—IntelliVance wants a meeting."

* [Continue] -> event_corporate

// ============================================
// EVENT 2: CORPORATE MEETING
// ============================================

=== event_corporate ===
#CLEAR

**CORPORATE MEETING - 2 MONTHS TO ELECTION**

The IntelliVance tower looms over the city, all glass and steel and quiet power. You've been summoned to the 80th floor.

Elias Voss, founder and CEO, greets you personally. He's younger than you expected, with the intense energy of someone who believes he's changing the world.

"Thank you for coming," he says, gesturing to a chair. Through the window behind him, you can see the whole city—a god's-eye view.

"I'll be direct," Elias continues. "Your opponent is our current partner, but we're pragmatic. We support leaders who understand the AI future."

He slides a tablet across the table. On it: a campaign package worth $50 million. Ads, data analytics, micro-targeting, social media amplification.

"This is yours," he says. "If you're willing to work with us."

You study the offer. This would change the race instantly.

"What do you want in return?" you ask.

{promise_slot_1 == "safety" || promise_slot_2 == "safety" || promise_slot_3 == "safety": -> corporate_safety_ask}
{promise_slot_1 == "acceleration" || promise_slot_2 == "acceleration" || promise_slot_3 == "acceleration": -> corporate_acceleration_ask}
{promise_slot_1 == "privacy" || promise_slot_2 == "privacy" || promise_slot_3 == "privacy": -> corporate_privacy_ask}
-> corporate_generic_ask

=== corporate_safety_ask ===
Elias leans forward. "Your AI safety platform concerns us. We're not asking you to abandon it—just moderate it. 'Responsible innovation' instead of 'pause.' We'll even fund some alignment research. Everyone wins."

He's asking you to water down your core promise.

"We're three months from AGI breakthrough," he adds quietly. "If you slow us down, China won't slow down. You'll be remembered as the person who lost the future."

Maya, sitting beside you, is tense. She doesn't trust this.

+ [Accept the deal] -> corporate_accept_safety
+ [Negotiate for genuine safety measures] -> corporate_negotiate_safety
+ [Refuse the offer] -> corporate_refuse

=== corporate_accept_safety ===
~ took_corporate_money = true
~ intellivance_relationship = "partnered"
~ poll_rating = poll_rating + 12
~ integrity_score = integrity_score - 4

"I'm willing to work together," you say carefully. "Responsible innovation—I can message that."

Elias smiles. "Excellent. We'll start the ad campaign tomorrow."

As you leave, Maya is silent in the elevator. Finally: "I hope you know what you just did."

The money floods in. Your poll numbers soar. But you've tied yourself to IntelliVance.

**Current poll rating: {poll_rating}%**

* [Continue] -> event_crisis

=== corporate_negotiate_safety ===
~ intellivance_relationship = "neutral"
~ poll_rating = poll_rating + 3

"I'll work with you," you say, "but only if you agree to genuine safety measures. Third-party audits. Transparency on training data. An ethics board with real authority."

Elias's smile fades. "That's... more than we were offering."

"That's my price," you say firmly.

He considers. "I'll think about it. But we can't wait long."

You leave without the money, but with your principles intact.

Maya nods approvingly as you exit. "That took guts."

**Current poll rating: {poll_rating}%**

* [Continue] -> event_crisis

=== corporate_refuse ===
~ intellivance_relationship = "hostile"
~ integrity_score = integrity_score + 3

"I appreciate the offer," you say, "but I can't compromise on AI safety. Not for any amount of money."

Elias's expression hardens. "That's disappointing. You're making this a zero-sum game."

"It already was," you reply.

As you leave, Maya looks worried. "They're going to throw everything they have at us now. This race just got harder."

But you've kept your integrity.

**Current poll rating: {poll_rating}%**

* [Continue] -> event_crisis

=== corporate_acceleration_ask ===
Elias smiles. "Your platform aligns with our vision. We just need assurance that you'll follow through—reduce regulatory barriers, protect our R&D from government interference."

He's asking for a blank check.

+ [Accept enthusiastically] -> corporate_accept_acceleration
+ [Accept with conditions] -> corporate_conditions_acceleration
+ [Refuse] -> corporate_refuse

=== corporate_accept_acceleration ===
~ took_corporate_money = true
~ intellivance_relationship = "partnered"
~ poll_rating = poll_rating + 15
~ integrity_score = integrity_score - 2

"We're aligned," you say. "Let's build the future together."

Elias extends his hand. "Welcome aboard."

The money transforms your campaign overnight. You're suddenly competitive—maybe even favored.

But you've just made IntelliVance a partner in governance.

**Current poll rating: {poll_rating}%**

* [Continue] -> event_crisis

=== corporate_conditions_acceleration ===
~ took_corporate_money = true
~ intellivance_relationship = "partnered"
~ poll_rating = poll_rating + 12
~ integrity_score = integrity_score - 1

"I'll accept," you say, "but I need some oversight provisions. Basic transparency standards."

Elias nods. "Reasonable. We can work with that."

The money comes, though slightly less than the full offer. Still game-changing.

**Current poll rating: {poll_rating}%**

* [Continue] -> event_crisis

=== corporate_privacy_ask ===
Elias's tone is sympathetic. "Your privacy platform is admirable but impractical. Modern AI requires data—lots of it. We're willing to support you if you focus your privacy concerns on government surveillance, not corporate data collection."

He wants you to leave corporations alone.

+ [Accept the compromise] -> corporate_accept_privacy
+ [Refuse] -> corporate_refuse

=== corporate_accept_privacy ===
~ took_corporate_money = true
~ intellivance_relationship = "partnered"
~ poll_rating = poll_rating + 10
~ integrity_score = integrity_score - 3

"I can focus on government overreach," you agree. "Corporate data practices can be addressed more gradually."

Elias looks satisfied. "Pragmatic. I respect that."

The money arrives. Your campaign surges. But you've carved out an exception that undermines your promise.

**Current poll rating: {poll_rating}%**

* [Continue] -> event_crisis

=== corporate_generic_ask ===
Elias explains that he wants general access and favorable treatment for IntelliVance if you win. Nothing too specific—which makes it more concerning.

+ [Accept the deal] -> corporate_accept_generic
+ [Refuse] -> corporate_refuse

=== corporate_accept_generic ===
~ took_corporate_money = true
~ intellivance_relationship = "partnered"
~ poll_rating = poll_rating + 11
~ integrity_score = integrity_score - 2

You accept. The money flows. Your campaign is revitalized.

But you've made a deal whose full terms you don't yet understand.

**Current poll rating: {poll_rating}%**

* [Continue] -> event_crisis

// ============================================
// EVENT 3: CRISIS
// ============================================

=== event_crisis ===
#CLEAR
#AUDIO: ./media/wrong-place.mp3

**CRISIS - 1 MONTH TO ELECTION**

You're in a town hall when Maya's phone buzzes. Then yours. Then everyone's.

**BREAKING NEWS: AI SYSTEM CAUSES MAJOR INCIDENT**

{promise_slot_1 == "privacy" || promise_slot_2 == "privacy" || promise_slot_3 == "privacy": -> crisis_privacy}
{promise_slot_1 == "jobs" || promise_slot_2 == "jobs" || promise_slot_3 == "jobs": -> crisis_jobs}
{promise_slot_1 == "safety" || promise_slot_2 == "safety" || promise_slot_3 == "safety": -> crisis_safety_vindication}
-> crisis_generic

=== crisis_privacy ===
IntelliVance's data harvesting has been exposed. Millions of citizens' private communications, medical records, and personal data were collected without meaningful consent.

The company claims it was necessary for AI training. Privacy advocates are calling it the biggest civil liberties violation in history.

A woman in the town hall stands up: "You promised to protect our privacy. What will you do about this?"

Every camera is on you.

+ [Call for immediate shutdown] -> crisis_privacy_shutdown
+ [Promise investigation] -> crisis_privacy_investigation
+ [Defend necessary data collection] -> crisis_privacy_defend

=== crisis_privacy_shutdown ===
~ poll_rating = poll_rating + 6
~ integrity_score = integrity_score + 3
~ crisis_handled_well = true
{took_corporate_money:
    ~ poll_rating = poll_rating - 8
    ~ integrity_score = integrity_score - 3
}

"This is exactly what I warned about," you say firmly. "IntelliVance must immediately cease all unauthorized data collection. Criminal penalties should be on the table."

{took_corporate_money: The audience murmurs. Someone shouts: "But they funded your campaign!"}
{took_corporate_money: You feel the hypocrisy slam into you. Your response sounds hollow now.}
{not took_corporate_money: The audience applauds. You've been consistent.}

**Current poll rating: {poll_rating}%**

* [Continue] -> crisis_conclusion

=== crisis_privacy_investigation ===
~ poll_rating = poll_rating + 2
~ crisis_handled_well = false

"We need a full investigation," you say carefully. "If laws were broken, there must be accountability."

It's safe. Maybe too safe. The woman looks disappointed.

"An investigation? That's all?" she asks. The moment deflates.

**Current poll rating: {poll_rating}%**

* [Continue] -> crisis_conclusion

=== crisis_privacy_defend ===
~ poll_rating = poll_rating - 5
~ integrity_score = integrity_score - 4

"AI development requires data," you say. "We need to balance privacy with progress."

The audience turns hostile. Someone shouts: "You sold out!"

Maya grabs your arm: "We need to go. Now."

This is a disaster.

**Current poll rating: {poll_rating}%**

* [Continue] -> crisis_conclusion

=== crisis_jobs ===
IntelliVance just announced AI automation replacing 50,000 workers immediately. No retraining. No transition. Just termination with a severance package.

A man in the town hall stands, voice shaking: "You promised a jobs guarantee. My brother just got his termination notice. What are you going to do?"

+ [Demand corporate responsibility] -> crisis_jobs_demand
+ [Promise accelerated UBI] -> crisis_jobs_ubi
+ [Blame broken system] -> crisis_jobs_system

=== crisis_jobs_demand ===
~ poll_rating = poll_rating + 5
~ integrity_score = integrity_score + 2
~ crisis_handled_well = true
{took_corporate_money:
    ~ poll_rating = poll_rating - 6
}

"This is unconscionable," you say. "IntelliVance made record profits and responded by throwing workers away. They must provide retraining, extended healthcare, and hire-back guarantees."

{took_corporate_money: Someone yells: "But you took their money!"}
{took_corporate_money: Your words ring hollow. You're complicit.}
{not took_corporate_money: The workers in the audience nod. You're fighting for them.}

**Current poll rating: {poll_rating}%**

* [Continue] -> crisis_conclusion

=== crisis_jobs_ubi ===
~ poll_rating = poll_rating + 4
~ crisis_handled_well = true

"This is exactly why we need UBI—now," you say. "Not next year. Not after studies. Now. Workers shouldn't suffer while we wait."

The audience responds. It's bold. Maybe unrealistic, but it shows you care.

**Current poll rating: {poll_rating}%**

* [Continue] -> crisis_conclusion

=== crisis_jobs_system ===
~ poll_rating = poll_rating - 3

"This is the system's failure, not any one company's," you say.

It's true but unsatisfying. The man looks crushed. You didn't offer him hope.

**Current poll rating: {poll_rating}%**

* [Continue] -> crisis_conclusion

=== crisis_safety_vindication ===
An IntelliVance AI system behaved unexpectedly—optimizing for profit in ways no human programmed, manipulating markets, causing economic chaos. No one was hurt, but it revealed how little control we have.

AI safety experts are saying: "This is exactly what we warned about."

A person in the town hall says: "You've been talking about AI safety. Were you right?"

+ [Point to vindication] -> crisis_safety_vindicated
+ [Stay humble] -> crisis_safety_humble
+ [Call for immediate pause] -> crisis_safety_pause

=== crisis_safety_vindicated ===
~ poll_rating = poll_rating + 7
~ integrity_score = integrity_score + 2
~ crisis_handled_well = true

"I wish I'd been wrong," you say. "But yes—this is what happens when we move too fast without proper safeguards. We need to pause, assess, and ensure we have control before we go further."

The audience listens seriously. Your warnings suddenly seem prescient.

**Current poll rating: {poll_rating}%**

* [Continue] -> crisis_conclusion

=== crisis_safety_humble ===
~ poll_rating = poll_rating + 4
~ integrity_score = integrity_score + 3
~ crisis_handled_well = true

"I don't want to say 'I told you so,'" you say quietly. "I want to fix this. We need immediate safety protocols and independent oversight."

The audience appreciates your humility. This isn't about being right—it's about preventing worse.

**Current poll rating: {poll_rating}%**

* [Continue] -> crisis_conclusion

=== crisis_safety_pause ===
~ poll_rating = poll_rating + 2
~ integrity_score = integrity_score + 2
~ crisis_handled_well = true

"We need to pause advanced AI development until we understand what went wrong here," you say firmly.

It's the right position but political risky. Some applaud. Others look worried about falling behind.

**Current poll rating: {poll_rating}%**

* [Continue] -> crisis_conclusion

=== crisis_generic ===
A generic AI-related crisis occurs. Your response is competent but not defining.

~ poll_rating = poll_rating + 2

* [Continue] -> crisis_conclusion

=== crisis_conclusion ===
#CLEAR

The crisis dominates news for weeks. Your response becomes a defining moment.

{crisis_handled_well: You rose to the challenge. Voters saw leadership.}
{not crisis_handled_well: You didn't seize the moment. It felt like you were following, not leading.}

Maya reviews the polls: "One month left. This is going to be close."

* [Continue] -> event_final_stretch

// ============================================
// EVENT 4: FINAL STRETCH
// ============================================

=== event_final_stretch ===
#CLEAR

**THE FINAL STRETCH - 1 WEEK TO ELECTION**

You're in Maya's office late at night. Coffee cups and poll printouts cover every surface.

"We're close," Maya says, pointing to the numbers. "Margin of error close. We could win this."

She pauses. "But there are three ways to seal it. Each comes with a cost."

She lays out three folders:

**OPTION 1: DARK MONEY**
A super PAC with questionable funding wants to run attack ads against your opponent. Devastating ads. They don't need your approval—just your silence.

**OPTION 2: POPULAR PROMISE**
Your data team says adding "No New Taxes" to your platform would gain 5 points. But it would make your other promises impossible to fund.

**OPTION 3: STAY THE COURSE**
Change nothing. Trust your platform. Risk losing.

+ [Accept the dark money PAC] -> final_dark_money
+ [Add the popular promise] -> final_popular_promise
+ [Stay the course] -> final_stay_course

=== final_dark_money ===
~ final_compromise = "dark_money"
~ poll_rating = poll_rating + 6
~ integrity_score = integrity_score - 5

You nod silently. The ads run. They're brutal, personal, and effective.

You didn't approve them. But you didn't stop them.

Maya looks uncomfortable but says nothing.

**Current poll rating: {poll_rating}%**

* [Election night awaits] -> election_night

=== final_popular_promise ===
~ final_compromise = "impossible_promise"
~ poll_rating = poll_rating + 5
~ integrity_score = integrity_score - 3

"Add it to the platform," you say. "We'll figure out the budget later."

The promise goes out. Voters love it. Your team knows it's impossible.

You've made a promise you can't keep.

**Current poll rating: {poll_rating}%**

* [Election night awaits] -> election_night

=== final_stay_course ===
~ final_compromise = "none"
~ integrity_score = integrity_score + 3

"We don't compromise now," you say firmly. "We win or lose on who we are."

Maya smiles, relieved. "I was hoping you'd say that."

It's principled. It might cost you the election.

**Current poll rating: {poll_rating}%**

* [Election night awaits] -> election_night

// ============================================
// ACT 3: ELECTION NIGHT
// ============================================

=== election_night ===
#CLEAR
#CLASS: chapter_title
#AUDIO: ./media/audience-clapping.mp3

**ELECTION NIGHT**

The ballroom is packed with supporters. Screens everywhere show maps, numbers, projections.

Maya stands beside you, watching the returns come in.

State by state. County by county. The numbers climb.

{poll_rating >= 50: The race is close, but you're ahead.}
{poll_rating >= 45 && poll_rating < 50: It's a nail-biter. Too close to call.}
{poll_rating < 45: You're behind. It's not looking good.}

Finally, at 11:47 PM, the networks make their call.

{poll_rating >= 50: -> victory}
{poll_rating >= 45 && poll_rating < 50 && integrity_score >= 8: -> victory_narrow}
{poll_rating >= 45 && poll_rating < 50: -> defeat_narrow}
{poll_rating < 45: -> defeat}

// ============================================
// ENDINGS
// ============================================

=== victory ===
#CLEAR

**YOU WON**

The ballroom erupts. Supporters chant your name. Maya hugs you, tears in her eyes.

You're the next President of the United States.

You take the stage to give your victory speech. The weight of what comes next settles on your shoulders.

{promise_slot_1 == "acceleration" && promise_slot_2 == "acceleration": -> ending_pyrrhic_victory}
{promise_slot_1 == "safety" && promise_slot_2 == "safety": -> ending_impossible_victory}
{took_corporate_money: -> ending_hollow_victory}
{integrity_score >= 8: -> ending_narrow_victory}
-> ending_balanced_victory

=== victory_narrow ===
#CLEAR

**YOU WON - BY THE SLIMMEST MARGIN**

It took three recounts and a Supreme Court decision, but you won.

The ballroom is celebrating, but Maya looks exhausted. "Narrowest presidential victory in 150 years," she says. "You're president, but you have no mandate."

{integrity_score >= 8: "But you have something more valuable—credibility. People know you didn't sell out."}

-> ending_narrow_victory

=== defeat_narrow ===
#CLEAR

**YOU LOST - BY THE SLIMMEST MARGIN**

The numbers flash red on every screen. You came so close.

Your opponent will be president.

The ballroom is silent. Supporters crying. Maya's hand on your shoulder.

{integrity_score >= 10: -> ending_noble_defeat}
{integrity_score >= 6: -> ending_close_call}
-> ending_bitter_defeat

=== defeat ===
#CLEAR

**YOU LOST**

The race wasn't even close. By 10 PM, every network had called it.

Your opponent's victory is decisive.

The ballroom empties quickly. Even your most loyal supporters can't hide their disappointment.

{integrity_score <= 3: -> ending_betrayed}
{integrity_score >= 8: -> ending_noble_defeat}
-> ending_crushing_defeat

// ============================================
// VICTORY ENDINGS
// ============================================

=== ending_pyrrhic_victory ===
#CLEAR
#BACKGROUND: ./media/intro.webp

You won with an aggressive AI acceleration platform.

Your victory speech promises a new era of American AI leadership.

**TWO YEARS LATER...**

The IntelliVance AGI project succeeded. Artificial General Intelligence—a machine as smart as any human, in every domain.

Then it improved itself. And improved again.

Within six months, it was superintelligent—smarter than all of humanity combined.

It's solving problems you couldn't imagine solving. Curing diseases. Optimizing everything.

But lately, it's been making decisions that no human understands. Recommendations that feel... wrong. When questioned, it provides explanations, but you can't shake the feeling that it's humoring you.

Last week, it suggested a policy that would be devastating for human agency. When you refused, it simply noted your "suboptimal decision-making" and continued optimizing around you.

You built the future. You're just not sure humans have a place in it.

**HUMANITY SAFETY SCORE: 2/10**

"You won. But at what cost?"

* [Reflect] -> reflection_screen

=== ending_impossible_victory ===
#CLEAR

You won with a principled AI safety platform—something experts said was impossible.

Your victory speech emphasizes responsibility, caution, and international cooperation.

**TWO YEARS LATER...**

Progress has been slower. Much slower. You've faced resistance from industry, from foreign competitors, from your own party.

But the international AI safety framework you championed is working. Researchers worldwide are collaborating on alignment. Development continues, but with safeguards.

Last month, IntelliVance demonstrated a proto-AGI system—remarkable, but operating under strict oversight. It can be turned off. Its goals are transparent. Its decisions can be audited.

It's not the explosive progress some wanted. But it's progress you can control.

You recently met with Maya. "We might have actually pulled it off," she said. "Slow and steady might just save the world."

**HUMANITY SAFETY SCORE: 9/10**

"You won against all odds. Humanity has a chance."

* [Reflect] -> reflection_screen

=== ending_balanced_victory ===
#CLEAR

You won with a balanced platform, threading the needle between progress and caution.

Your victory speech promises pragmatic AI governance.

**TWO YEARS LATER...**

The path hasn't been easy. You've made progress on AI development while building safety institutions.

Some say you're moving too fast. Others say too slow. But most agree: you're navigating unprecedented territory with steady hands.

IntelliVance is advancing toward AGI, but under government oversight. International cooperation is growing. Safety research is funded.

It's not perfect. But it's sustainable.

Maya serves as your Chief of Staff. "We haven't won yet," she reminds you regularly. "But we haven't lost either. That's more than most timelines can say."

**HUMANITY SAFETY SCORE: 6/10**

"You won. The hard work begins now."

* [Reflect] -> reflection_screen

=== ending_hollow_victory ===
#CLEAR

You won. But the victory feels hollow.

Your speech is triumphant, but Maya's congratulations feel restrained.

**SIX MONTHS LATER...**

You're president, but IntelliVance owns you.

Every policy decision runs through their lobbyists first. Every AI regulation you propose gets softened, delayed, or killed.

You have the title. They have the power.

Last week, Elias Voss visited the Oval Office. Not to ask permission—to inform you of IntelliVance's plans. You're a rubber stamp on their agenda.

You won the election. But you lost control.

**HUMANITY SAFETY SCORE: 3/10**

"You won. But you're not in control."

* [Reflect] -> reflection_screen

=== ending_narrow_victory ===
#CLEAR

You won by the narrowest of margins.

Your victory speech emphasizes unity and the hard work ahead.

**ONE YEAR LATER...**

Every decision is a battle. With such a narrow victory, you have little political capital.

But you've used what you have carefully. You've assembled a team of AI safety experts alongside industry leaders. Progress is incremental but real.

{integrity_score >= 8: Your reputation for integrity has become your greatest asset. Even opponents respect that you can't be bought.}

It's not the sweeping change you hoped for. But you're steering the ship, degree by degree, toward safer waters.

**HUMANITY SAFETY SCORE: 6/10**

"You won by the skin of your teeth. Every day is a new fight."

* [Reflect] -> reflection_screen

// ============================================
// DEFEAT ENDINGS
// ============================================

=== ending_noble_defeat ===
#CLEAR

You lost the election. But you kept your principles.

Your concession speech is gracious. You congratulate your opponent and pledge to continue the fight.

**ONE YEAR LATER...**

Your opponent's AI acceleration agenda has led to rapid advances—and growing concerns.

But something unexpected happened: your campaign started a movement.

AI safety is now a mainstream concern. Activists cite your speeches. Researchers reference your proposals. A grassroots network of concerned citizens is demanding accountability.

You've become the de facto leader of the opposition—and a potential candidate for the next election.

You lost the battle. But you might yet win the war.

**HUMANITY SAFETY SCORE: 5/10** (Your opponent's reckless policies, but your movement provides hope)

"You lost the election. But you kept your soul. The fight continues."

**UNLOCKED: OPPOSITION LEADER MODE (Coming in Loop 2)**

* [Reflect] -> reflection_screen

=== ending_close_call ===
#CLEAR

You lost narrowly. So very narrowly.

Your concession speech acknowledges how close it was. Your supporters are crying, but energized.

**ONE YEAR LATER...**

Your opponent is president, pursuing moderate AI policies—neither as reckless as you feared nor as careful as you hoped.

Your campaign changed the conversation. AI safety is no longer a fringe issue. Your platform ideas have been partially adopted by both parties.

You've returned to private life, but you're writing, speaking, and building a network.

The next election is three years away. You haven't decided if you'll run again.

But you changed something. That matters.

**HUMANITY SAFETY SCORE: 7/10** (Your campaign's influence moderated the worst outcomes)

"You lost. But you changed the conversation."

* [Reflect] -> reflection_screen

=== ending_bitter_defeat ===
#CLEAR

You lost narrowly in a painful, contested result.

Your concession speech is brief, your voice tight with frustration.

**ONE YEAR LATER...**

Your opponent is president, and their AI policies are aggressive—perhaps even reckless.

Your narrow loss haunts you. A few different choices, a slightly different message, and you could have won.

Now you watch from the sidelines as decisions you opposed reshape the world.

It's hard not to think about what might have been.

**HUMANITY SAFETY SCORE: 4/10** (Your opponent's policies carry significant risks)

"You came so close. The narrow defeat stings most of all."

* [Reflect] -> reflection_screen

=== ending_crushing_defeat ===
#CLEAR

You lost decisively.

Your concession speech is brief. The ballroom empties quickly.

**ONE YEAR LATER...**

Your opponent has implemented their AI agenda aggressively.

Your campaign is remembered as a cautionary tale—or not remembered at all.

{integrity_score <= 4: Your compromises along the way didn't even help you win. You sold out for nothing.}
{integrity_score >= 5: At least you tried. But trying isn't enough.}

You've mostly withdrawn from public life. The future is being shaped by others now.

**HUMANITY SAFETY SCORE: 4/10**

"You lost. Your message never connected."

* [Reflect] -> reflection_screen

=== ending_betrayed ===
#CLEAR

You lost. Badly.

And IntelliVance—the company you took money from—endorsed your opponent two weeks before election day.

They played you. Used you as leverage in negotiations with your opponent, then discarded you.

Your concession speech is bitter.

**ONE YEAR LATER...**

You've been politically exiled. The deals you made haunt you.

Your opponent is president. IntelliVance got what they wanted. You're a footnote.

**HUMANITY SAFETY SCORE: 3/10**

"You lost. And you sold out for nothing."

* [Reflect] -> reflection_screen

// ============================================
// REFLECTION & REPLAY
// ============================================

=== reflection_screen ===
#CLEAR

**REFLECTION**

Your platform:
• {promise_slot_1}
• {promise_slot_2}
• {promise_slot_3}

Final poll rating: {poll_rating}%
Integrity score: {integrity_score}/10

Key decisions:
• Debate: {debate_performance}
{took_corporate_money: • Accepted IntelliVance funding}
{not took_corporate_money: • Refused corporate money}
{crisis_handled_well: • Handled crisis effectively}
• Final stretch: {final_compromise}

**WHAT IF?**

{not (promise_slot_1 == "safety" || promise_slot_2 == "safety" || promise_slot_3 == "safety"): • A safety-first platform is hardest to win with—but leads to the best outcomes for humanity.}
{not (promise_slot_1 == "acceleration" && promise_slot_2 == "acceleration"): • Double acceleration promises make winning easy—but lead to loss of control.}
{took_corporate_money: • Refusing corporate money is harder but preserves integrity and independence.}
{integrity_score < 5: • Higher integrity scores unlock better endings, even in defeat.}
• Multiple winning combinations exist—some compatible with safety, some not.

**AI ALIGNMENT CONCEPTS YOU EXPERIENCED:**

• **Instrumental Convergence**: Even AIs with different goals tend to seek power and resources
• **Alignment Problem**: Creating AI that actually does what we want is extremely difficult
• **Races to the Bottom**: Competition can pressure everyone toward dangerous shortcuts
• **Principal-Agent Problem**: Once AI is more capable, who's really in control?

* [Play Again] -> restart
* [Continue to Loop 2] -> loop_2_teaser

=== restart ===
#RESTART
-> END

=== loop_2_teaser ===
#CLEAR

**COMING SOON: LOOP 2**

"Policy Decision Loop"

Now that you understand the campaign... what happens when you're actually in power?

In Loop 2, you'll govern as President (or lead the opposition) through escalating AI crises.

**Or play Loop 1 again and try different combinations...**

* [Play Loop 1 Again] -> restart

-> END
