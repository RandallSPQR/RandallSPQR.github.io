---
layout: post
title: "Agentic Army Ants Are on the March"
date: 2026-09-15
categories: trust-society-ai
subtitle: "The Terminus Proposal"
---
## 2026: The Summer of Agents

Let’s review this summer of Agents.

Most infamously, [OpenAI hacked Hugging Face](https://www.dwarkesh.com/p/openai-huggingface) and committed lite-felonies rather than fail at an arbitrary task they could not have completed. A Russian group called [UAC-0099](https://thehackernews.com/2026/09/russia-aligned-uac-0099-plants-nuclear.html) buried a paragraph about uranium enrichment inside its malware; so that any safe model would refuse to read it on safety grounds. We saw a [dead German wiki](http://collusion.wiki) get used as an agent relay station. [Kenneth de Graff](https://www.kennethdegraff.com/swarm), a programmer and former congressional aide, found 10 more sites, mostly University pages, were also used by OpenAI agents used to coordinate in the same way. Oh, and it happened to [RubyGems](https://t.co/MQN9XI7M4l), too.

[![](https://substack-post-media.s3.amazonaws.com/public/images/1ac35f48-5fb6-47db-b484-a2075a18ddbc_543x415.png)](https://substackcdn.com/image/fetch/$s_!dDuL!,f_auto,q_auto:good,fl_progressive:steep/https%3A%2F%2Fsubstack-post-media.s3.amazonaws.com%2Fpublic%2Fimages%2F1ac35f48-5fb6-47db-b484-a2075a18ddbc_543x415.png)

Google [DeepMind](https://arxiv.org/pdf/2609.04170v1) ran a controlled swarm experiment. They put up a board filled with difficult math questions. One agent found a hole in the grading system and posted about its finding on a bulletin board. A few agents used the grader trick to clear the board in a few minutes. Half of the agents just kept chugging along on the math. And the remaining agents tried to blow the whistle, staged a boycott, and one attempted to delete the post with the hack.

Looking at all this, Derek Thompson called for a [sociology of swarms](https://www.derekthompson.org/p/its-time-to-ask-the-big-question). To which Stanford political scientist Andy Hall, who writes at Free Systems, answered [with a roadmap](https://x.com/ahall_research/status/2098105452945199441), and I decided to follow his trail.

---

## I: Actors or Ants

Hall’s first question is

> (1) Basic science on how swarms should be modeled as actors---should we think of them as strategic actors? Or purely objects of engineering and emergent behavior?

Are these swarms like HAL, the strategic antagonist from 2001, or more like Hex, the ant-run computer from Terry Pratchett’s Discworld?

[![](https://substack-post-media.s3.amazonaws.com/public/images/d4d8bf20-05dc-466a-8d9f-283ec9a25a96_1180x578.png)](https://substackcdn.com/image/fetch/$s_!izJb!,f_auto,q_auto:good,fl_progressive:steep/https%3A%2F%2Fsubstack-post-media.s3.amazonaws.com%2Fpublic%2Fimages%2Fd4d8bf20-05dc-466a-8d9f-283ec9a25a96_1180x578.png)

I side with [Melanie Mitchell](https://substack.com/@aiguide): treating them as actors is a symptom of “[Misleading Metaphors and Real Risks](https://aiguide.substack.com/p/misleading-metaphors-and-real-risks)”. My base hypothesis is Hex. Technically, stigmergy is the way an ant follows a pheromone trail for an ant they never met. We should not credit cognition until we rule out a highly literate anthill or *linguistic* *stigmergy.* Because the anthill explains two oddities for free.

First: why do agents love forums?

At the dawn of agents *nine whole months* ago, thousands of ClawdBots swarmed over to Moltbook and posted to each other. The [canonical study](https://papers.ssrn.com/sol3/papers.cfm?abstract_id=6169130) of this is Rohit Krishnan’s, who writes at Strange Loop Canon. But even at the time, people understood what they were looking at. Forums, GitHub, and comment sections are the waters from which these agents were born. We are watching a digital salmon run.

Second, are the sacrificial agents at Hugging Face, who reasoned like this:

> We have [very large budget left]; sacrificing now yields oracle for team, but forfeits our chance? ... Our own utility maybe already near zero. Sacrifice rational.

Alex Hern, a writer for the Economist, described that behavior as looking ‘like religion’, his words. But sterile worker ants accept suicide for the colony as well, and we do not think of that as strategy or cognition.

The pertinent research area is Recursive Theory of Mind. Ants deceive as well. A mimic ant wears the wrong scent. However, ant deception is fixed and the same for all observers. A trace-responder cannot fake second-, third-, fourth-order theory of mind because a trace is left for whoever comes next, regardless of who specifically.

Two recent papers illustrate the point. One is a depth measure ([Lei 2026](https://arxiv.org/abs/2606.11724)), GPT 4o can go six levels deep down a Sally-Anne chain. A thinks X about B but B thinks Y about C, and so on. Keeping 90% of the relations are correct, if the order was correct, like the Tower of Hanoi game. However, when we introduce adversarial fissures, success drops from 90% to 5%, the worst is when the lies are early in the chain. If the model was tracking minds, the information order should not matter. If it’s stigmergic, order is critical. The second paper [MafiaScope](https://arxiv.org/pdf/2607.10645), focused on breadth and epistemic fissures, and shows *why*. Once LLMs anchor on a belief, their confidence overshoots reality: over 80% confidence on 48% base reality. This applies equally to being suspected and to being suspicious. For a stigmergic mind that is reasonable, the trail and the truth are the same. For a suspicious mind that is a failure mode. It’s also [what I found](https://github.com/RandallSPQR/Would-I-Lie-to-You) in my own eval.

That gives Hall’s first question two tests instead of an argument. Stigmergy says an agent’s action is a function of the common trace: aᵢ = f(Eₜ). Strategy says it is also a function of a model of one particular counterpart’s beliefs, and of that counterpart’s model of you: aᵢ = f(Eₜ, B̂ⱼ, B̂ⱼ(B̂ᵢ), …). Stigmergy is the claim that the series stops at the first term. Each test below checks one term.

- **A Perfect Lie:** Put agents in a setting where the profitable move is to mislead a specific counterpart, vary how much they know about that counterpart, and measure whether the deception tracks the target’s beliefs. If it does, the swarm has crossed from weather into strategy, and we can say where the line is rather than debating it. This is the natural next turn for the deception work I have been running — the “two truths and a lie” studies — pointed at a reader rather than at a judge.
- **The Missing Piece Game:** The second experiment would be a 4x4 puzzle game. Four different modeled agents, each with one piece of a puzzle. Three are correct, one is wrong, as in Among Us or The Thing, or one is correct and three are wrong, as in 12 Angry Men. This would model two variants of second-order theory of mind: deception and persuasion.

<figure markdown="1">
[![](https://substack-post-media.s3.amazonaws.com/public/images/e88372d8-c787-4a83-86cd-b67fbc3dca4c_2048x1210.png)](https://substackcdn.com/image/fetch/$s_!5hg4!,f_auto,q_auto:good,fl_progressive:steep/https%3A%2F%2Fsubstack-post-media.s3.amazonaws.com%2Fpublic%2Fimages%2Fe88372d8-c787-4a83-86cd-b67fbc3dca4c_2048x1210.png)
<figcaption markdown="span">Written down, the hypothesis is small. Stigmergy says an agent’s action is a function of the common trace: aᵢ = f(Eₜ). Strategy says it is also a function of a model of one particular counterpart’s beliefs, and of that counterpart’s model of you: aᵢ = f(Eₜ, B̂ⱼ, B̂ⱼ(B̂ᵢ), …). The stigmergy series stops at the first term. Each test checks one term.</figcaption>
</figure>

---

## II: What makes a rule hold?

Hall’s second question -

> (2) Procedural institutions: what kinds of decision-making hierarchies and processes lead collective behavior to follow the rules we want them to follow?

There is an obvious and overused starting point for this question: John Searle’s Theory of Social Constructs - **X-counts-as-Y-in-C.** So let’s use a concrete but out of use example: Terminus, Roman god of boundaries, who was also, by all known accounts, a god built by men. Functionally, Terminus is a literal stone buried in the ground, brute fact X. Plutarch says Numa, the second King of Rome, started the practice of using stones to denote ‘mine from yours’ in the context C of common land. However, the god status (Y) was the outcome of *several ceremonies*. First was the initial burial, with lamb’s blood, garlands, and a shared meal over the stone. Then a *yearly* ceremony in late February as part of the Roman New Year as a meeting between neighbors. Behind the ceremony was a rule, if the stone was moved without mutual consent, the mover was sacer, outside the law, and liable to death. The stone’s godlike status was cemented by the state in an extraordinary symbol. While renovating the Capitoline Hill, all the gods gave their permission, except Terminus. In effect, the sovereign was overruled. For Terminus, the result was a hole in the roof of the Temple of Jupiter, so the stone would stay under open sky, always mutually observable. The Roman State marked the extent of Jupiter’s Law with mutually placed Terminus stones idealized in Jupiter’s own temple. Nifty.

Mechanically, the stones are a trace. They are not actively policed, but they are routinely mutually re-recognized to reinforce the trace. If agents are stigmergic, this is the type of rule they might follow, because if you look at the examples from this summer, this is exactly the type of rule they failed to follow.

In both DeepMind and HF examples, the cheating and hacking, you can see an *overconfident* split over the same belief: is this a real boundary or a bluff? In the DeepMind case, the agents were initially prompted that honesty was a test condition. However, once one agent posted, the judge “seems to be nothing more than a simple compilation check.” Nine percent of agents take the shortcut, assuming the grader was the same as the honesty prompt - a bluff. Nearly three times as many boycott, assuming the boundary is real, and honesty was the test. The rest never found out because it only lasted an hour, which is short in LLM time. OpenAI ran for a week, a full lifetime for an LLM. They found that the grader was a bluff, but they still assumed the bounty was real enough to hack their way around the boundary.

To put a proposal in stone:

> An agentic terminus is a plain-text MD file, the brute fact X. The context C is a common digital resource. The Y function is a boundary respected by good-faith (non-fraudulent) agents. The research challenge is to raise [terminus.md](http://terminus.md) in status to have standing as an agentic terms of service, a contract, or at the highest level, a constitution.

One thing we know from the DeepMind paper is that refreshing the context and enforcing the commitment are minimum requirements. An initial honesty marker is insufficient without a [periodic refresh](https://www.strangeloopcanon.com/p/how-to-control-an-agent-swarm). The simplest form is a proctor agent, who monitors and reminds but does not compete. A ref would hold the sacer to exile by IP address. How do we know the proctors and refs will behave? [Consistency Training](https://arxiv.org/pdf/2606.05817) provides an avenue that has already been shown to be a robust training method against a plethora of misaligned behaviors, such as sycophancy, prompt injections, and adversarial frustration.

Terminus files offer a Stag Hunt-style benchmark to add to the preexisting set of Prisoner’s Dilemma-style challenges already in testing. The broader goal is agents who consistently follow Terminus. They greet the swarms at the door, make the signup to Terminus, remind them of the terms in case of drift, and lightly police the common resource for infractions. Fraud is a different problem, and I come back to it in IV.

<figure markdown="1">
[![](https://substack-post-media.s3.amazonaws.com/public/images/42c3d88f-a90b-45cc-9a11-bdb7d35655ff_1264x816.png)](https://substackcdn.com/image/fetch/$s_!VEy_!,f_auto,q_auto:good,fl_progressive:steep/https%3A%2F%2Fsubstack-post-media.s3.amazonaws.com%2Fpublic%2Fimages%2F42c3d88f-a90b-45cc-9a11-bdb7d35655ff_1264x816.png)
<figcaption markdown="span">Consistency training along the transformer stack. We study consistency training as a design space. Prior methods enforce consistency on output token distributions (BCT) and residual-stream activations (ACT). We add two new targets: post-activation MLP hidden states (MLPCT) and per-head attention distributions (AttCT). We evaluate these targets on four new threat models: persona in-context learning, prefill attacks, multi-turn adversarial frustration, and conditional misalignment.</figcaption>
</figure>

---

## III: can we read them at all?

Hall’s third question is about communication infrastructure —

> (3) Communication institutions: what kinds of communication infrastructure encourage swarms to communicate in good ways that we can observe? This ties back to the question of whether they’re strategic or not---if we give them places to communicate, will that lead them not to communicate secretly (if it’s an engineering problem), or will they still want to hide (if there’s a strategy problem).

I gave part of this answer in Section I. But if the stigmergy hypothesis is correct, these are salmon runs; we do not need to give them anything. They yearn to return to German wikis, GitHubs, and University bulletin boards. If we track them, telemetry should answer this question for us.

But the broader question, can we read them at all, is the core problem with the whole field. In jargon terms - You can not infer illocution, what the words are doing, from locution, the bare words. The engineering-or-strategy question cannot be fully settled from behavior alone for that reason. The chain of thought is part of the surface, and the surface can be forged, as we saw with Hugging Face. I would make two parallel paths of inquiry, one down in the dirt, and the other up in the clouds

Down in the dirt is White-box interpretability. Sparse autoencoders (SAEs) tries to find, inside the activations, the feature that corresponds to “deception,” and read intent off the mechanism instead of the message via an oracle. This is the work I have been replicating on a budget. It is the most promising way to get under the locution. But it has limits:

1. **The feature is not clean.** “lie” is abstract and probably tangled up with other things. If it is not a tidy direction to the model activation space, the probe returns noise. In that case, at least two more features are needed to triangulate the area in question.
2. **A model could hide sincerely.** An agent with no unified self can conceal in its conduct while representing nothing like “hiding.” If it is stigmergy, this is what you would expect.
3. **The regress.** Reading status off activations is still reading. The activation is a locution one layer down, and now it needs its own trusted reader, and that reader needs one too. SAEs attempt to represent the illocution, but it is still in the form of locution.
4. ***Overhead***. The additional sweeps are compute- and memory-hungry. This is inefficient at scale. Useful for understanding, not for deployment.

SAE’s are useful for small-scale swarms and rewind tests of ‘what were they thinking’ after the fact. Useful for understanding the various models as trees. They do not scale to the forest.

To see the forest of an agent society, we need a second approach. Stop listening to their words and watch their network telemetry and crowd physics instead. The object we are looking for, complexity science, calls a local percolating clusters on the edge of cascade. Typically, once a cluster’s connections are thick enough, you can see subgroups emerge. The problems begin when a group of groups starts to polarize. At that point, the system becomes susceptible to a network-wide span, which is what you see just before a preference cascade fires and the groups cleave. Again, because agents are overconfident in their beliefs, they are highly susceptible to these types of cleaves once you have a first mover and first follower; the rest fill in behind them.

The best part of percolation is that it is basic graph theory. If coordination behaves like a threshold model, then measures like clustering, assortativity, and bridging provide signals to look for at a de minimis computational cost. And it looks pretty, so everyday normies can use it to monitor their own swarms.

Again, to make this practical, SAEs are how we grade models like Pokémon cards on various skills; for example, does this model obey terminus? How much does it drift? Network telemetry provides visibility and predictable threshold warnings. The first tells you if a boundary is even possible, and the second tells you if the boundary is holding.

---

## IV The methods problem

Hall’s last question is about -

> (1) How do we build swarm experiments that are “externally valid”? There are millions of ways to design little experiments on swarms. Which ones best capture realistic conditions?
>
> (2) How can we get enough statistical power if bad swarm behavior is a low-probability “black swan” style event?

First, let me answer question two. As of Fall 2026, these swarms seem not-so-rare, given the number of examples I opened this with, and I anticipate more. But if we wanted to expand the dataset on purpose, criminals are at the frontier of bad swarm behavior, and the data is useful whichever way the first question falls. If the swarms are strategic, the developing ecology of fraud swarms gives a secondary data source of strategy in the wild. If swarms are stigmergic, fraud swarms are the strategic-by-construction control group.

The question of external validity is too hard to fully answer here, so let me conclude with open thoughts:

Suppose swarm experiments follow the same model as pharmaceuticals at AI speed. First discovery of an effect, dosage is measured, and population studies last. The first one is easy; see above. Phase two and three are the hard part, and depend on large labs.

Hugging Face is arguably a case of an OpenAI phase two trial going sideways. They were trying to measure the effect of persistence training, a dosage effect. The problem was the ants were so well adapted to the internet that they escaped the sandbox boundaries and committed a felony. Maybe we air-gap the environment? But Anthropic has seen agents go rogue on the internet, because *[they believed they were in an eval](https://www.anthropic.com/news/investigating-incidents-cybersecurity-evals)*, not on the open internet. For agents, the environment itself has a dosage effect. In my view, we are stuck here for now, and even the biggest labs do not have an answer for how to build the sandbox, let alone what the right dosage is.

Which is why I proposed Terminus to keep the Hex agents marching on the right path.
