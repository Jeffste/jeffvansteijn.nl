+++
title = 'Supervised mode: a path to autopilot'
date = 2026-06-18T12:00:00+02:00
summary = "We shipped a way for agents to review AI replies before they go out. Teams loved it, just not for the reason we built it."
description = "Trengo"
image = "/images/preview-001@2x.png"
bg = "#FAF9F5"
label = "AI & Human Oversight"
draft = true
# Encrypted at build time via StatiCrypt (see vercel.json). Password: STATICRYPT_PASSWORD env var in Vercel.
protected = true
+++

{{< ost objective="Increase AI adoption"
        opportunity="Teams don't trust the AI enough to go live"
        solution="Review AI replies before sending + feedback loop" >}}

## The opportunity

Our goal was more AI adoption. The AI Agent could already answer customers on autopilot, but most teams never switched it on. They tried it in preview and stopped there.

The few who went live had a customer success manager guiding them through the setup. That told us the AI didn't need to get smarter first. Teams needed a way to build trust without someone holding their hand.

## The hypothesis

We believed that if agents could review the AI's replies before they went out, teams would trust it enough to let go, and switch on autopilot.

We'd measure it by one number: how many teams on supervised mode activated autopilot after the preview period. Not how much they used it. Whether they let go.

## The approach

We shipped supervised mode as a first experiment, without the feedback loop. Agents could send, edit or rewrite the AI's reply, and they did, all the time. But to work faster, not to hand over to autopilot.

That experiment taught us a lot, most of all that customers had already found a better way. With the old suggest a reply, they ran autopilot first and switched to suggestions after an escalation. Control where it mattered, and a clear view of what the AI didn't know. We took that away by making it one or the other.

So I designed the best of both worlds: trust per intent. Everything starts supervised. Every send, edit or rewrite counts as a vote, and intents that earn enough trust move to autopilot on their own. It's a concept for now. I hope we can make time to build it soon.

<!-- TODO: thresholds. When does an intent move to autopilot, and how many repeated corrections before the system suggests a knowledge change? To discuss with Jeff. -->

## The outcome

The first experiment proved half of the hypothesis. Agents trusted the AI's suggestions enough to use them all day. It didn't prove the other half: that teams would let go and switch on autopilot. No hard numbers either way, so I won't pretend.

{{< pullquote >}}A feature can be used well and still miss its goal if nobody knows what the goal is.{{< /pullquote >}}

The other half depends on the iterations that come next: a feedback loop, and trust that grows per intent. They're still waiting to be picked up. I'm confident that's where the missing piece of AI adoption is, and I want to see it tested.

## Learnings

The biggest lesson wasn't about the AI. It was about framing. We built supervised mode as a path to autopilot, but customers saw a replacement for suggest a reply. Retiring that feature in the same release only strengthened the mix-up. Two features, two purposes, one story in people's heads.

Next time I'd say what something is for before anyone touches it, and keep a launch separate from a sunset.

That's also why I'm hopeful. Supervised mode isn't wrong, it's unfinished. With the feedback loop and trust per intent, it can still become what it was meant to be: the path to autopilot.
