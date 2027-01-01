---
title: tim waldin
description: evals for ai agents, and tools for running coding agents. the 30-second version of tim.waldin.net.
---

i build evals for ai agents at [lindy](https://lindy.ai) in san francisco. on my own i build tools for running coding agents.

[resume (pdf)](/resume.pdf) · timothy@waldin.net · [github](https://github.com/twaldin) · [x](https://x.com/twaldin)

## the short list

### [which coding agent fixes real bugs?](/blog/2026-04-20-agentelo-155-combos)

i ran 155 pairs of model and coding tool on up to 42 real open-source bugs each, 3,602 runs in all. same model, same 41 bugs: gpt-5.4 fixed 90% of the broken tests in opencode, 80% in codex cli and 71% in swe-agent. one agent wrote tests that passed whether or not the bug was fixed, so i changed the scorer.

[write-up](/blog/2026-04-20-agentelo-155-combos) · [every run](https://tim.waldin.net/agentelo/leaderboard) · [code](https://github.com/twaldin/agentelo)

### [easl](/projects/easl)

a desktop app for running coding agents side by side in real terminals, next to the code, a browser and your notes. click a box in a diagram and it goes into the agent's next prompt. free, MIT, for macOS, windows and linux.

![an easl board: agent terminals, a call graph, a live web page, code and a note](/gui/easl.webp)

[easl.sh](https://easl.sh) · [source](https://github.com/twaldin/easl) · [why i built it](/blog/2026-10-04-easl)

### [hone](/projects/hone)

improves prompts and code with a model that never grades its own work. first result: on 9 bugs it had never seen, claude haiku 4.5 went from fixing 65% of the broken tests to 85%, better in all 3 repeats. 9 is a small number, so the write-up says what went wrong too: my first try trained on 3 bugs and got worse on new ones.

[write-up](/blog/2026-04-19-hone-haiku-20pp) · [source](https://github.com/twaldin/hone)

### [tradeupbot](https://tradeupbot.app)

a paid web app i built and run alone. it watches four CS2 marketplaces and finds trades that make money.

[tradeupbot.app](https://tradeupbot.app) · [source](https://github.com/twaldin/trade-up-bot)

## the fun part

this site is really a terminal. every visitor gets their own docker container. no mouse required (mice tolerated). [enter the terminal](/)
