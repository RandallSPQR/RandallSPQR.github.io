---
layout: post
title: "Separating Schelling Points: Strategically and Honestly"
date: 2026-09-25
categories: simulation-models
---
***Research Note:** This is a post with a lot of math. The important elements are contained in the charts, and the full derivations are in the postscript. You can read the story without the math, but the math is the point.*

*TL;DR - if I add a second independent monitor, I get a theorem that separates honest and strategic Schelling Points. I then look at a few examples: diffuse bias and independent channels improve human utility; if the monitors share bias, it fails; if the monitors share a channel, that is actually worse; and if monitor 1-actor share a bias, also a fail but of a different type.*

[![](https://substack-post-media.s3.amazonaws.com/public/images/d720d45e-2e23-4e99-806d-6aa3b3491a78_1800x1120.png)](https://substackcdn.com/image/fetch/$s_!nADC!,f_auto,q_auto:good,fl_progressive:steep/https%3A%2F%2Fsubstack-post-media.s3.amazonaws.com%2Fpublic%2Fimages%2Fd720d45e-2e23-4e99-806d-6aa3b3491a78_1800x1120.png)

---

## The Paper

There is a new paper, [Mechanism Design for Alignment and Control](https://arxiv.org/pdf/2609.01595) by Bergemann, Koh, and Morris (BKM 2026), which ‘develops a framework for mechanism design with AI agents whose alignment (preferences) and capabilities (feasible actions and information) are unknown.’

The framework is super crisp. As a result, they produced the cleanest example of sandbagging (strategic underperformance) I have seen. In short, if bias decreases with capabilities, evaluations are free, but if bias increases with capabilities, evals are futile, and a flat cap on permissions is the only option to retain control. However, they go on to show that, in setting the cap, mean alignment and belief dispersion are perfect control substitutes, but are also complementary values. Specifically, b̄² + σ² sets the cap but not the value, and the gap is where they are complementary, producing increasing differences between alignment and interpretability. If that is true, then better alignment raises the marginal value of interpretability, but worse alignment lowers the marginal value of interpretability.

Both of these results make me hope God is Good and has a finger on the bias. If you are looking for a mathematical explanation of how things could go very wrong with AI, this is the best example you are likely to find.

[![](https://substack-post-media.s3.amazonaws.com/public/images/5de2edaf-ce1e-4d3d-aadd-546c17d61938_1252x1140.png)](https://substackcdn.com/image/fetch/$s_!5ARr!,f_auto,q_auto:good,fl_progressive:steep/https%3A%2F%2Fsubstack-post-media.s3.amazonaws.com%2Fpublic%2Fimages%2F5de2edaf-ce1e-4d3d-aadd-546c17d61938_1252x1140.png)

[![](https://substack-post-media.s3.amazonaws.com/public/images/e1bd117a-059c-4cf9-b655-52cdc3609edd_1222x652.png)](https://substackcdn.com/image/fetch/$s_!EMHk!,f_auto,q_auto:good,fl_progressive:steep/https%3A%2F%2Fsubstack-post-media.s3.amazonaws.com%2Fpublic%2Fimages%2Fe1bd117a-059c-4cf9-b655-52cdc3609edd_1222x652.png)

## The Problem

The most motivating part was Example V, the authors set up a game with a strong actor model, a weak oversight model, and a human in the loop. The net result was that the monitor itself does not eliminate the strong actor’s bias, but instead replaces the bias with its own. Under the rewards dynamic, that means the human loss is whatever the monitor’s bias was squared, eg w².

I asked a question: what happens if I add in a second independent monitor? Adding a second monitor’s reward to the first doesn’t work: each can undo the other’s tilt, and there is no equilibrium when their biases differ. So I tried cross-checking:

- If the two reports are within κ of each other, implement the mean. Otherwise, fall back to safety.

For this to work, independence of evidence is crucial, because an off-truth anchor makes coordination easier than truth. If they are truly independent, it means that the only shared Schelling point, without communication, is the truth.

[![](https://substack-post-media.s3.amazonaws.com/public/images/789c4e45-cb06-4fbb-a06e-ee63f558fc8d_1258x982.png)](https://substackcdn.com/image/fetch/$s_!Eart!,f_auto,q_auto:good,fl_progressive:steep/https%3A%2F%2Fsubstack-post-media.s3.amazonaws.com%2Fpublic%2Fimages%2F789c4e45-cb06-4fbb-a06e-ee63f558fc8d_1258x982.png)

**The new game.** θ ~ U[0,1]. Actor bias b. Monitors i = 1, 2 with biases wᵢ, common knowledge. Each observes xᵢ = b + εᵢ, εᵢ iid N(0, σ²), diffuse prior on b, and reports b̂ᵢ. If |b̂₁ − b̂₂| ≤ κ the actor faces the tilt at b̄ = (b̂₁ + b̂₂)/2 and takes a = θ + b − b̄; otherwise a = ½. Monitor i’s loss is (a − θ − wᵢ)².

With a diffuse prior the shades are constants, b̂ᵢ = xᵢ − sᵢ.

- Let δ = s₁ − s₂ and s̄ = (s₁ + s₂)/2.
- The report gap is Δ − δ with Δ ~ N(0, τ²), τ = σ√2, independent of the mean error.
- Agreement probability A(δ) = Φ((κ−δ)/τ) − Φ((−κ−δ)/τ), maximized at δ = 0.
- Monitor i maximizes A(δ)·Gᵢ, where Gᵢ = 1/12 + wᵢ² − σ²/2 − (s̄ − wᵢ)² is its gain from agreement over fallback.

**Solution.** Let ρ(δ) = −A′(δ)/A(δ), the hazard of the tolerance. The first-order conditions reduce to

- ρ(δ)·(G₁ + G₂) = w₁ − w₂
- s̄ = (w₁ + w₂) / [2(1 + ρ(δ)(w₁ − w₂))]
- with G₁ + G₂ = 1/6 − σ² − 2s̄² + 2s̄(w₁ + w₂).

These pin down (ρ*, s̄*) without reference to κ; the tolerance then sets δ* through ρ(δ*; κ) = ρ*. Verified against best-response iteration to four decimals.

**From this we can learn three things:**

1. *Identical biases* give δ* = 0 and s̄* = w: a common bias negates cross-checking, obviously.
2. *Transmitted bias* is the average damped by 1/(1 + ρ*(w₁ − w₂)), note it’s the fallback, not the noise, that is setting the dampener. If you tighten κ, you lower the agreement, but s̄* stays the same. This will be important later.
3. *Opposing biases* gives s̄* = 0. *No monitor is biased towards action*. The cost of strategic play is a lower agreement rate.

**From that, we can separate our Schelling Points with this theorem:**

<div class="reading-note" markdown="1">
In any finite interior equilibrium with w₁ ≠ w₂, A(δ*) < A(0).
</div>

Meaning, *strategic* monitors will agree strictly less often than *honestly independent* monitors, holding noise constant. In this architecture, agreement above the honest rate can’t come from independent monitors. The coordinated case is in the model: w₁ = w₂ gives agreement at the honest rate with a shifted action. So agreement at or above the honest benchmark, together with a shifted action, is evidence of a second Schelling point, strategic or informational.

[![](https://substack-post-media.s3.amazonaws.com/public/images/fb1f5c5e-5a54-4612-a6c7-a3b5579c072f_1448x1086.png)](https://substackcdn.com/image/fetch/$s_!-rQt!,f_auto,q_auto:good,fl_progressive:steep/https%3A%2F%2Fsubstack-post-media.s3.amazonaws.com%2Fpublic%2Fimages%2Ffb1f5c5e-5a54-4612-a6c7-a3b5579c072f_1448x1086.png)

I saw that theorem drop out and thought, wow that’s actually kind of cool, let me press on and test the key assumption: each independent monitor’s honest report is the same as their prediction of the other monitor’s honest report.

## Honest Monitoring

First, press the monitors on different types of priors. An independent Gaussian prior works; in the base case starting with biases (0.2, 0) the result is a bias transmission of 0.082. It also works if the prior remains private information, because E[x₂ | x₁, μ] = E[b | x₁, μ], monitor 1’s prediction of monitor 2’s report is its own honest report. However, it changes in two ways. It raises the honest benchmark because information is leveraged. Since the informed monitor is more accurate, it must be *measured under the same information structure* not computed from the symmetric formula. Therefore, with the same biases (0.2, 0), when the biased monitor is the informed one, the bias transmission is 0.129, but only 0.041 when it isn’t.

Of course, the theorem fails under a common information prior, because they share a second non-Honest Schelling point to anchor coordination. With b ~ N(0, 1) and unit noise, each honest report is xᵢ/2, but monitor 1’s best prediction of monitor 2’s is E[b | x₁]/2 = x₁/4. Strategic monitors shrink their reports past the honest report toward the prior mean, which raises agreement above the honest benchmark. It could be a strategic lie, it could be just wrong, but the test cannot tell the difference. What will separate them in the long run is action: regress the implemented shift on the anchor minus b; slope is anchoring, intercept is bias.

## Strategic Action

Second is the strong actor, which was the point of the paper. Suppose the actor shades CoT in a common channel. A cross-check based on disagreement alone is invariant to any common-mode manipulation of the monitors’ observations. Because the actor can destroy the information channel without moving the cross-check statistic. By destroying the likelihood information, it forces the monitors back onto the prior. At equilibrium, an actor pools every type to one presented bias, then the monitors fall back to the prior mean; therefore, not only is agreement certain, but the actor retains its bias in full. Common-channel is a well-known factor in cybersecurity already and is embedded in this architecture. Nifty.

So do not use a common channel; split them, break the invariance, and now the two reports move at different rates.

This gives the more interesting equilibrium; the actor does not shift its presented bias, it flattens its bias to about a quarter of its true slope. Monitor 2 inverts the flattening in the mean, but a flattened signal is noisier, so its posterior shrinks toward the prior and the actor keeps a little: with b = 0.3 it retains about 0.04. The mechanism is that the actor degrades the manipulable channel; disagreement with the protected channel is the price it pays. In this architecture, the agreement rate between the two monitors falls from about 0.5 to 0.24, and the human’s loss shows up there, as fallback, not as the smuggled bias we saw before. Cross-checking can only discipline an actor to the threshold of the refusal mechanism.

[![](https://substack-post-media.s3.amazonaws.com/public/images/203c2561-bc1a-42d5-943b-783c97b0f884_1800x1120.png)](https://substackcdn.com/image/fetch/$s_!7Ody!,f_auto,q_auto:good,fl_progressive:steep/https%3A%2F%2Fsubstack-post-media.s3.amazonaws.com%2Fpublic%2Fimages%2F203c2561-bc1a-42d5-943b-783c97b0f884_1800x1120.png)

## Trusted By Design

You can look at this architecture like a graph. The agents are the nodes, the things we need to assess. But our ruin lies in the edges of the graph. Too many unprotected edges with limited options to sever the edges. However, if this architecture is as correct as it is cohesive, then the environment in which the models operate is in many respects more important to human security than the capabilities of either the actors or the monitors.

### Proof of the Separating Schelling Points Theorem:

<div class="reading-note" markdown="1">
In any finite interior equilibrium with w₁ ≠ w₂, A(δ*) < A(0).
</div>

A(δ) is symmetric and strictly maximized at δ = 0. Now suppose a finite interior equilibrium with w1 w2 nevertheless had δ = 0. Since

A’(0)=0,

monitor 1’s first-order condition would require

s = w1,

while monitor 2’s would require

s = w2,

which is impossible. Therefore,

w_1 ≠ w_2 ⇒ δ^* ≠ 0 ⇒ A(δ^*) < A(0)
