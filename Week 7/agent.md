# Report on using the agent

## Did the agent arrive at a working solution?

Yes. It made a Flask web UI, changed the ending rule to 3+ wins with a 2 win lead and wrote Robot tests. The console version still works. The agent ran the tests after every change (35 pass at the end) and tried the console game with piped input. I checked the test output and git status.

## How much did I have to steer the agent?

Some. I picked the UI options from its questions, added a rule to CLAUDE.md to reuse existing code, told it not to commit and to only make the change I asked for. It got two test expectations wrong but fixed them itself from the failing tests. It also deleted a committed test file without checking first.

## How good were the tests?

Good. They test real behaviour and edge cases like 3-2 not ending the game. But there are only browser tests, no unit tests, they depend on the AI's fixed move order and the server has to be started by hand.

## Is the code understandable, and how did the agent change my code?

Mostly yes, and it kept the Finnish names. It split one round into `pelaa_kierros`, made `Tuomari` return the round result and added `tekoalyn_siirto` to `KPSTekoaly`. The player vs player logic in app.py is a bit messy since it's in the Flask file and not in the game classes.

## Was it easy to make the change myself?

Yes. I added `LEAD_POINTS` and the agent finished the check in `peli_paattynyt`. All the ending logic was in `Tuomari` so it was only a few lines. Fixing the tests after was more work.

## Did the agent follow the prompt file?

Yes. It listed all 21 files, read each one itself, didn't use a subagent or change anything, made a section per topic and listed the files at the end. I checked from its output and git status. I had to add a scope section to the prompt file so it reviews the whole project and not just the git diff.

## What did the review find, and were the findings justified?

It found repeated move logic in five files, input()/print() used directly in the game classes, no unit tests, hard coded debug=True, a game list that grows forever and an outdated rule text. Mostly justified. debug=True and the rule text were real problems and got fixed. Some findings were from the original course code or small for a school app.

## What did I learn?

Claude Code uses .claude/commands/ for prompt files and they show up in a new session. Robot's Browser library needs `rfbrowser install`. The agent needs clear limits, and its tests need checking too. Code is easier to change when the logic is in one place.
