# Report on Playwright MCP and skills

## How did using the Playwright MCP server go?

It worked but it was quite slow. Copilot started the app, opened it in the browser, clicked through the menu, all three game modes and the game over screen, and tested invalid input by sending requests from the page (an invalid move, an unknown game mode and /peli with no game). Everything it tested passed.

It didn't find real problems. The only "bug" it reported was that End game shows the Game over screen instead of going straight to the menu, but that is how it's meant to work. My skill text ("End game ends a game early and Play again goes back to the menu") was a bit unclear there.

It also skipped part of the skill. It didn't test 3-2 to 4-2, 3-3 to 5-3, draws not counting or the history with more than five rounds, even though they were in the list. It did say so in the report. These long games are where the real problems would be, for example the progress label can show "4/3".

## Did the agent use the skill without a separate request?

Yes. I only asked it to make sure the application still works and didn't mention the skill. The report follows the skill's format exactly (the table with expected, result and PASS/FAIL, then bugs, then what wasn't tested), so it clearly loaded the skill on its own.

The description helped because it says both what the skill does and when to use it ("Use when the user interface has been changed or when asked to test the user interface"). Checking that the app still works is close enough to that. With a short description like "UI tests" the agent probably wouldn't have connected it to my request.

## When to use a skill, a prompt file or an instructions file?

An instructions file (copilot-instructions.md, AGENTS.md or CLAUDE.md) is for rules that should always apply in the project, like reuse existing code, how to run the tests and what the architecture is. It's loaded every time so it should be short.

A prompt file is for a task I start myself when I want it, like the code review with /katselmointi. The agent doesn't run it on its own.

A skill is for a longer how-to that the agent picks up by itself when the situation matches, like UI testing after a UI change. Only the description is loaded at first, so it doesn't fill up the context when it isn't needed.
